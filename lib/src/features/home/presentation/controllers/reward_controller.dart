import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/fetch_current_user_usecase.dart';
import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/connect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/disconnect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_reward_history_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/listen_reward_stream_usecase.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

enum PrayerNamesEnum { fajr, sunrise, dhuhr, asr, maghrib, isha }

class RewardController extends GetxController {
  final AddToCalendarUsecase addToCalendarUsecase;
  final GetCalendarUsecase getCalendarUsecase;
  final GetRewardHistoryUsecase getRewardHistoryUsecase;
  final ConnectRewardSocketUsecase connectRewardSocketUsecase;
  final DisconnectRewardSocketUsecase disconnectRewardSocketUsecase;
  final ListenRewardStreamUsecase listenRewardStreamUsecase;
  final FetchCurrentUserUsecase fetchCurrentUserUsecase;

  RewardController({
    required this.addToCalendarUsecase,
    required this.getCalendarUsecase,
    required this.getRewardHistoryUsecase,
    required this.connectRewardSocketUsecase,
    required this.disconnectRewardSocketUsecase,
    required this.listenRewardStreamUsecase,
    required this.fetchCurrentUserUsecase,
  });

  RxList<RewardCalendarModel> rewardCalendar = <RewardCalendarModel>[].obs;
  Rx<RewardCalendarModel> currentCalendar = RewardCalendarModel().obs;
  RxNum totalPoints = RxNum(0);
  RxInt currentIndex = RxInt(0);

  @override
  void onInit() async {
    log('On Init Working on logout also');
    fetchRewardCalendar();
    await getTotalRewards();
    connectSocket();
    super.onInit();
  }

  void fetchRewardCalendar() async {
    final now = DateTime.now();
    final startDate = DateTime.utc(now.year - 2, 1, 1);
    final todaysDate = DateTime.utc(now.year, now.month, now.day);
    log('Today UTC Date: $todaysDate');

    final result = await getCalendarUsecase.call(startDate);
    if (result.isNotEmpty) rewardCalendar.value = result;

    for (var calendar in rewardCalendar) {
      if (calendar.createdAt == todaysDate) {
        currentCalendar.value = calendar;
      }
    }
  }

  void onDateChange(DailyPrayer day) async {
    final year = int.tryParse(day.date!.gregorian.year) ?? 2025;
    final month = day.date?.gregorian.month['number'];
    final dayNo = int.tryParse(day.date!.gregorian.day) ?? 1;
    final currentDate = DateTime.utc(year, month, dayNo);

    bool foundCalendar = false;
    for (var calendar in rewardCalendar) {
      if (calendar.createdAt == currentDate) {
        currentCalendar.value = calendar;
        foundCalendar = true;
        break;
      }
    }

    // If no matching calendar found, create a new one with the correct date
    if (!foundCalendar) {
      var newCalendar = RewardCalendarModel();
      newCalendar.createdAt = currentDate;
      currentCalendar.value = newCalendar;
    }
  }

  void recordPrayer(
    PrayerNamesEnum name,
    DailyPrayer calendar,
    String prayerTime,
  ) async {
    final now = DateTime.now();
    final day = int.parse(calendar.date!.gregorian.day);
    final month = calendar.date?.gregorian.month['number'];
    final year = int.parse(calendar.date!.gregorian.year);
    final createdAt = DateTime.utc(year, month, day);
    final prayerDateTime = convert12To24DateTime(prayerTime);
    final hour = prayerDateTime.hour;
    final minute = prayerDateTime.minute;
    final tempTime = DateTime(year, month, day, hour, minute);
    Map<String, dynamic> requestData = {};
    requestData = {'prayer': name.name};

    if (now.isBefore(tempTime)) {
      final prayer = name.name.capitalize;
      Fluttertoast.showToast(
        msg: 'Unable to record because \n$prayer has not started.',
        backgroundColor: AppColors.darkGreen.withValues(alpha: 0.8),
      );
      return;
    }

    // Set the createdAt for currentCalendar if it's not set
    if (currentCalendar.value.createdAt == null) {
      currentCalendar.value.createdAt = createdAt;
    }

    // Update the prayer field in currentCalendar
    switch (name) {
      case PrayerNamesEnum.fajr:
        currentCalendar.value.fajr = !currentCalendar.value.fajr;
      case PrayerNamesEnum.dhuhr:
        currentCalendar.value.dhuhr = !currentCalendar.value.dhuhr;
      case PrayerNamesEnum.asr:
        currentCalendar.value.asr = !currentCalendar.value.asr;
      case PrayerNamesEnum.maghrib:
        currentCalendar.value.maghrib = !currentCalendar.value.maghrib;
      case PrayerNamesEnum.isha:
        currentCalendar.value.isha = !currentCalendar.value.isha;
      default:
    }
    currentCalendar.refresh();

    // Check if the calendar entry exists in rewardCalendar
    bool foundExisting = false;
    for (var i = 0; i < rewardCalendar.length; i++) {
      if (rewardCalendar[i].createdAt == createdAt) {
        rewardCalendar[i] = currentCalendar.value;
        foundExisting = true;
        break;
      }
    }

    // If no matching entry exists, add a new one
    if (!foundExisting) rewardCalendar.add(currentCalendar.value);
    rewardCalendar.refresh();

    // Send request to server
    requestData['createdAt'] = createdAt.toString();
    if (requestData.containsKey('prayer')) {
      await addToCalendarUsecase.call(requestData);
    }
  }

  void connectSocket() async {
    await connectRewardSocketUsecase.call();
    listenToRewardStream();
  }

  void disconnectSocket() async {
    await disconnectRewardSocketUsecase.call();
  }

  void listenToRewardStream() {
    listenRewardStreamUsecase.call().listen((data) {
      if (data != null) {
        totalPoints.value = data['rewards'];
      }
      log('total points: $totalPoints');
    });
  }

  Future<void> getTotalRewards() async {
    final now = DateTime.now();
    final result = await getRewardHistoryUsecase.call(now.year, now.month);
    if (result != null) {
      totalPoints.value = result.totalPointsAllTime;
    }
    log('Total Points Initial: $totalPoints');
  }

  void disposeValues() {
    rewardCalendar.clear();
    currentCalendar.value = RewardCalendarModel();
  }
}
