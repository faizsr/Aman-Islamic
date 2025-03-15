import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';

class PrayerTestModel {
  final String icon;
  final PrayerNamesEnum name;

  PrayerTestModel({
    required this.icon,
    required this.name,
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
  ),
  PrayerTestModel(
    icon: AppIcons.sunrise,
    name: PrayerNamesEnum.sunrise,
  ),
  PrayerTestModel(
    icon: AppIcons.dhuhr,
    name: PrayerNamesEnum.dhuhr,
  ),
  PrayerTestModel(
    icon: AppIcons.asr,
    name: PrayerNamesEnum.asr,
  ),
  PrayerTestModel(
    icon: AppIcons.maghrib,
    name: PrayerNamesEnum.maghrib,
  ),
  PrayerTestModel(
    icon: AppIcons.isha,
    name: PrayerNamesEnum.isha,
  ),
];

List<ImanTestPointModel> imanPointDummyData = [
  ImanTestPointModel(
    icon: AppIcons.prayerFilled2,
    title: 'Peforming \nprayers on time',
  ),
  ImanTestPointModel(
    icon: AppIcons.quranFilled2,
    title: 'Reading the \nQuran',
  ),
  ImanTestPointModel(
    icon: AppIcons.tasbih,
    title: 'Using the \nTasbih counters',
  ),
  ImanTestPointModel(
    icon: AppIcons.allah,
    title: 'Reciting the 99 \nnames of Allah',
  ),
  ImanTestPointModel(
    icon: AppIcons.profileFilled2,
    title: 'Sharing app \nwith others',
  ),
];

List<String> ummahImageList = ['', '', '', ''];
