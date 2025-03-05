import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/fetch_current_user_usecase.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calender_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/connect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/disconnect_reward_socket_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_calendar_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/get_reward_history_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/listen_reward_stream_usecase.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

enum PrayerNamesEnum { fajr, sunrise, dhuhr, asr, maghrib, isha }

class RewardController extends GetxController {
  final AddToCalenderUsecase addToCalenderUsecase;
  final GetCalendarUsecase getCalendarUsecase;
  final GetRewardHistoryUsecase getRewardHistoryUsecase;
  final ConnectRewardSocketUsecase connectRewardSocketUsecase;
  final DisconnectRewardSocketUsecase disconnectRewardSocketUsecase;
  final ListenRewardStreamUsecase listenRewardStreamUsecase;
  final FetchCurrentUserUsecase fetchCurrentUserUsecase;

  RewardController({
    required this.addToCalenderUsecase,
    required this.getCalendarUsecase,
    required this.getRewardHistoryUsecase,
    required this.connectRewardSocketUsecase,
    required this.disconnectRewardSocketUsecase,
    required this.listenRewardStreamUsecase,
    required this.fetchCurrentUserUsecase,
  });

  RxList<RewardCalendarModel> rewardCalendar = <RewardCalendarModel>[].obs;
  Rx<RewardCalendarModel> currentCalender = RewardCalendarModel().obs;
  Rx<UserModel> user = UserModel().obs;
  RxNum totalPoints = RxNum(0);

  @override
  void onInit() async {
    fetchRewardCalendar();
    await fetchCurrentUser();
    await getTotalRewards();
    connectSocket();
    super.onInit();
  }

  Future<void> fetchCurrentUser() async {
    final result = await fetchCurrentUserUsecase.call();
    if (result != null) user.value = result;
  }

  void markPrayer(
    PrayerNamesEnum name,
    DailyPrayer calender,
    String prayerTime,
  ) async {
    final now = DateTime.now();
    final day = int.parse(calender.date!.gregorian.day);
    final month = calender.date?.gregorian.month['number'];
    final year = int.parse(calender.date!.gregorian.year);
    final dateTime = DateTime.utc(year, month, day);
    final createdAt = dateTime.toIso8601String();
    final prayerDateTime = convert12To24DateTime(prayerTime);

    final hour = prayerDateTime.hour;
    final minute = prayerDateTime.minute;

    final tempTime = DateTime(year, month, day, hour, minute);

    if (now.isBefore(tempTime)) {
      Fluttertoast.showToast(
        msg:
            'Unable to record because \n${name.name.capitalize} has not started.',
        backgroundColor: AppColors.darkGreen.withValues(alpha: 0.8),
      );
      return;
    }

    Map<String, dynamic> requestData = {};
    switch (name) {
      case PrayerNamesEnum.fajr:
        requestData = {'prayer': name.name};
        final isTrue = currentCalender.value.fajr;
        if (isTrue) {
          currentCalender.value.fajr = false;
        } else {
          currentCalender.value.fajr = true;
        }
      case PrayerNamesEnum.dhuhr:
        requestData = {'prayer': name.name};
        final isTrue = currentCalender.value.dhuhr;
        if (isTrue) {
          currentCalender.value.dhuhr = false;
        } else {
          currentCalender.value.dhuhr = true;
        }
      case PrayerNamesEnum.asr:
        requestData = {'prayer': name.name};
        final isTrue = currentCalender.value.asr;
        if (isTrue) {
          currentCalender.value.asr = false;
        } else {
          currentCalender.value.asr = true;
        }
      case PrayerNamesEnum.maghrib:
        requestData = {'prayer': name.name};
        final isTrue = currentCalender.value.maghrib;
        if (isTrue) {
          currentCalender.value.maghrib = false;
        } else {
          currentCalender.value.maghrib = true;
        }
      case PrayerNamesEnum.isha:
        requestData = {'prayer': name.name};
        final isTrue = currentCalender.value.isha;
        if (isTrue) {
          currentCalender.value.isha = false;
        } else {
          currentCalender.value.isha = true;
        }
      default:
    }
    currentCalender.refresh();
    requestData['createdAt'] = createdAt;

    log('Prayer Data: $requestData');

    if (requestData.containsKey('prayer')) {
      await addToCalenderUsecase.call(requestData);
    }
  }

  void fetchRewardCalendar() async {
    final now = DateTime.now();
    final startDate = DateTime.utc(now.year - 2, 1, 1);
    final todaysDate = DateTime.utc(now.year, now.month, now.day);

    final result = await getCalendarUsecase.call(startDate);
    if (result.isNotEmpty) {
      rewardCalendar.value = result;
      for (var calender in rewardCalendar) {
        if (calender.createdAt == todaysDate) {
          currentCalender.value = calender;
        }
      }
    }
    log('Result Length: ${result.length}');
  }

  void onDateChange(DailyPrayer selectedDay) async {
    final day = int.parse(selectedDay.date!.gregorian.day);
    final month = selectedDay.date!.gregorian.month['number'];
    final year = int.parse(selectedDay.date!.gregorian.year);
    final currentDate = DateTime.utc(year, month, day);
    currentCalender.value = RewardCalendarModel();

    for (var calendar in rewardCalendar) {
      if (calendar.createdAt == currentDate) {
        currentCalender.value = calendar;
      }
    }
    log('Current Calendar After Refreshing: ${currentCalender.value.toJson()}');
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
        if (data['userId'] == user.value.id) {
          totalPoints.value = data['rewards'];
        }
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
    currentCalender.value = RewardCalendarModel();
  }
}
