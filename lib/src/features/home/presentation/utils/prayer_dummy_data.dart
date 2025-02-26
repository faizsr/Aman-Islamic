import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';

class PrayerTestModel {
  final String icon;
  final PrayerNamesEnum name;
  final String time;
  final bool isDone;
  final bool isSilent;

  PrayerTestModel({
    required this.icon,
    required this.name,
    required this.time,
    this.isDone = false,
    this.isSilent = false,
  });
}

class ImanTestPointModel {
  final String icon;
  final String title;

  ImanTestPointModel({
    required this.icon,
    required this.title,
  });
}

List<PrayerTestModel> prayerDummyData = [
  PrayerTestModel(
    icon: AppIcons.fajr,
    name: PrayerNamesEnum.fajr,
    time: '5:32 AM',
    isDone: true,
    isSilent: false,
  ),
  PrayerTestModel(
    icon: AppIcons.sunrise,
    name: PrayerNamesEnum.sunrise,
    time: '6:47 AM',
    isDone: true,
    isSilent: true,
  ),
  PrayerTestModel(
    icon: AppIcons.dhuhr,
    name: PrayerNamesEnum.dhuhr,
    time: '12:23 PM',
    isDone: false,
    isSilent: false,
  ),
  PrayerTestModel(
    icon: AppIcons.asr,
    name: PrayerNamesEnum.asr,
    time: '4:24 PM',
    isDone: false,
    isSilent: true,
  ),
  PrayerTestModel(
    icon: AppIcons.maghrib,
    name: PrayerNamesEnum.maghrib,
    time: '6:12 PM',
    isDone: false,
    isSilent: false,
  ),
  PrayerTestModel(
    icon: AppIcons.isha,
    name: PrayerNamesEnum.isha,
    time: '7:16 PM',
    isDone: false,
    isSilent: false,
  ),
];

List<ImanTestPointModel> imanPointDummyData = [
  ImanTestPointModel(
    icon: AppIcons.prayerFilled2,
    title: 'Peforming prayers on time',
  ),
  ImanTestPointModel(
    icon: AppIcons.quranFilled2,
    title: 'Reading the Quran',
  ),
  ImanTestPointModel(
    icon: AppIcons.tasbih,
    title: 'Using the Tasbih counters',
  ),
  ImanTestPointModel(
    icon: AppIcons.allah,
    title: 'Reciting the 99 names of Allah',
  ),
  ImanTestPointModel(
    icon: AppIcons.profileFilled2,
    title: 'Sharing app with others',
  ),
];

List<String> ummahImageList = [
  AppAssets.ummah1,
  AppAssets.ummah2,
  AppAssets.ummah3,
  AppAssets.ummah4,
];
