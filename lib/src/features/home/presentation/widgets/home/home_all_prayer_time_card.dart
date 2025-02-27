import 'dart:isolate';
import 'dart:math';

import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/helper/date_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/prayer_times_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/utils/prayer_dummy_data.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/home/home_calender_date_switcher.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

// Message class to communicate between the main isolate and background isolate
class PageChangeMessage {
  final int pageIndex;
  final SendPort responsePort;

  PageChangeMessage(this.pageIndex, this.responsePort);
}

// Result class to send back to the main isolate
class PageChangeResult {
  final int pageIndex;
  final bool success;

  PageChangeResult(this.pageIndex, this.success);
}

// Static function to run in the isolate
void _handlePageChangeIsolate(PageChangeMessage message) {
  // Processing in the isolate
  // Note: You can't directly access controllers here,
  // so we'll just send back the index to handle in the main isolate
  final result = PageChangeResult(message.pageIndex, true);
  message.responsePort.send(result);
}

class HomeAllPrayerTimeCard extends StatefulWidget {
  const HomeAllPrayerTimeCard({
    super.key,
  });

  @override
  State<HomeAllPrayerTimeCard> createState() => _HomeAllPrayerTimeCardState();
}

class _HomeAllPrayerTimeCardState extends State<HomeAllPrayerTimeCard> {
  final prayerTimesCtlr = Get.find<PrayerTimesController>();
  final rewardCtlr = Get.find<RewardController>();
  List<PrayerTestModel> prayerData = [];
  
  // Isolate-related fields
  Isolate? _isolate;
  ReceivePort? _receivePort;
  SendPort? _sendPort;
  
  @override
  void initState() {
    prayerData.addAll(prayerDummyData);
    prayerData.removeAt(1);
    _initIsolate();
    super.initState();
  }
  
  Future<void> _initIsolate() async {
    _receivePort = ReceivePort();
    
    // Listen for responses from the isolate
    _receivePort!.listen((message) {
      if (message is SendPort) {
        // Store the send port to communicate with the isolate
        _sendPort = message;
      } else if (message is PageChangeResult) {
        // Handle the result from the isolate
        _processPageChangeResult(message);
      }
    });
    
    // Create the isolate
    _isolate = await Isolate.spawn(
      (SendPort sendPort) {
        // Set up receive port inside the isolate
        final isolateReceivePort = ReceivePort();
        
        // Send the send port back to the main isolate
        sendPort.send(isolateReceivePort.sendPort);
        
        // Listen for messages from the main isolate
        isolateReceivePort.listen((message) {
          if (message is PageChangeMessage) {
            _handlePageChangeIsolate(message);
          }
        });
      },
      _receivePort!.sendPort,
    );
  }
  
  void _handlePageChange(int pageIndex) {
    if (_sendPort != null) {
      // Create a temporary receive port for this specific request
      final responsePort = ReceivePort();
      
      // Send the page index to the isolate
      _sendPort!.send(PageChangeMessage(pageIndex, responsePort.sendPort));
      
      // Listen for the response, then close the port
      responsePort.listen((message) {
        if (message is PageChangeResult) {
          _processPageChangeResult(message);
        }
        responsePort.close();
      });
    } else {
      // Fallback if isolate is not ready yet
      _processPageChangeDirectly(pageIndex);
    }
  }
  
  void _processPageChangeResult(PageChangeResult result) {
    // Process the result from the isolate in the main thread
    _processPageChangeDirectly(result.pageIndex);
  }
  
  void _processPageChangeDirectly(int value) {
    prayerTimesCtlr.changeDate(value);
    final day = prayerTimesCtlr.daysList[value];
    rewardCtlr.onDateChange(day);
  }

  @override
  void dispose() {
    // Clean up the isolate
    _isolate?.kill(priority: Isolate.immediate);
    _receivePort?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightGreen, AppColors.green],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          buildBackground(),
          Obx(() {
            if (prayerTimesCtlr.isLoading.value) {
              return buildTimesCard(h, true);
            }
            return buildTimesCard(h);
          }),
        ],
      ),
    );
  }

  Padding buildTimesCard(double h, [bool isLoading = false]) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        children: [
          const CalenderDateSwitcher(),
          vSpace8,
          Container(
            decoration: BoxDecoration(
              color: AppColors.teal,
              borderRadius: BorderRadius.circular(6),
            ),
            child: SizedBox(
              height: h * 0.27,
              child: isLoading
                  ? buildPageView(context)
                  : PageView.builder(
                      controller: prayerTimesCtlr.pageController.value,
                      itemCount: prayerTimesCtlr.daysList.length,
                      onPageChanged: _handlePageChange, // Using our new isolate handler
                      itemBuilder: (context, index) {
                        final day = prayerTimesCtlr.daysList[index];
                        return buildPageView(context, day);
                      },
                    ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildPageView(BuildContext context, [DailyPrayer? day]) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            5,
            (index) {
              String prayerTime = '';
              int nextPrayerIndex = 0;
              if (day != null) {
                final result = getTime(day, index);
                prayerTime = result[0];
                nextPrayerIndex = result[1];
              }
              var prayer = prayerData[index];
              var calender = rewardCtlr.currentCalender.value;
              var prayerChecklists = [
                calender.fajr,
                calender.dhuhr,
                calender.asr,
                calender.maghrib,
                calender.isha
              ];

              return buildTimeTile(
                day: day,
                context: context,
                icon: prayer.icon,
                name: prayer.name,
                time: prayerTime,
                isSilent: prayer.isSilent,
                isDone: prayerChecklists[index],
                isNext: index == nextPrayerIndex,
              );
            },
          ),
        ),
      );
    });
  }

  Widget buildTimeTile({
    required BuildContext context,
    required PrayerNamesEnum name,
    required String icon,
    bool isSilent = false,
    required String time,
    DailyPrayer? day,
    bool isDone = false,
    bool isNext = false,
  }) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, 4, 0, 4),
      decoration: day != null
          ? BoxDecoration(
              color: isNext ? AppColors.lightGreen : null,
              border: isNext
                  ? Border.all(color: AppColors.black.withValues(alpha: 0.1))
                  : null,
              borderRadius: BorderRadius.circular(8),
            )
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Iconify(icon),
          ),
          hSpace12,
          Text(
            name.name.capitalize!,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.white),
          ),
          const Spacer(),
          Text(
            time,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          hSpace2,
          KCheckBox(
            check: isDone,
            onPress: () {
              if (day != null) {
                rewardCtlr.markPrayer(name, day, time);
              } else {
                debugPrint('Day is null');
              }
            },
          ),
        ],
      ),
    );
  }

  Positioned buildBackground() {
    return Positioned(
      top: -30,
      left: -250,
      right: 250,
      child: IgnorePointer(
        child: Transform.scale(
          scale: 1.3,
          child: Transform.rotate(
            angle: pi / 40,
            child: Opacity(
              opacity: 0.5,
              child: Image.asset(
                AppAssets.artBoard,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List getTime(DailyPrayer day, int index) {
    final timings = day.timings;
    final prayerTimes = [
      timings?.fajr ?? '',
      timings?.dhuhr ?? '',
      timings?.asr ?? '',
      timings?.maghrib ?? '',
      timings?.isha ?? ''
    ];
    final nextPrayerIndex = getNextPrayerIndex(prayerTimes);
    final prayerTime = convert24To12Format(prayerTimes[index]);
    return [prayerTime, nextPrayerIndex];
  }
}