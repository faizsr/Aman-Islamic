import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

class JuzModel {
  final int surah;
  String surahArName;
  String surahEnName;
  final int ayah;
  List<SurahModel> surahs;

  JuzModel({
    required this.surah,
    this.surahArName = '',
    this.surahEnName = '',
    required this.ayah,
    this.surahs = const [],
  });

  factory JuzModel.fromJson(Map<String, dynamic> json) {
    return JuzModel(
      surah: json['surah'],
      ayah: json['ayah'],
    );
  }
}
