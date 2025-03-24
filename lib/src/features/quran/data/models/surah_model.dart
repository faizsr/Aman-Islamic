import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';
import 'package:hive_ce_flutter/adapters.dart';

part 'surah_model.g.dart';

@HiveType(typeId: 2)
class SurahModel {
  @HiveField(0)
  final int number;
  @HiveField(1)
  final String arName;
  @HiveField(2)
  final String enName;
  @HiveField(3)
  final String enNameTranslation;
  @HiveField(4)
  final int numberOfAyahs;
  @HiveField(5)
  final String revelationType;
  @HiveField(6)
  List<AyahModel> ayahs;

  SurahModel({
    this.number = 0,
    this.arName = '',
    this.enName = '',
    this.enNameTranslation = '',
    this.numberOfAyahs = 0,
    this.revelationType = '',
    this.ayahs = const [],
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    List<AyahModel> ayahs = [];
    if (json['ayahs'] != null) {
      var ayahList = json['ayahs'] as List;
      ayahs = ayahList.map((i) => AyahModel.fromJson(i)).toList();
    }
    if (json['verses'] != null) {
      var ayahList = json['verses'] as List;
      ayahs = ayahList.map((i) => AyahModel.fromJson(i)).toList();
    }

    return SurahModel(
      number: json['id'] ?? json['number'],
      arName: json['name'] ?? '',
      enName: json['transliteration'] ?? json['englishName'] ?? '',
      enNameTranslation:
          json['translation'] ?? json['englishNameTranslation'] ?? '',
      numberOfAyahs:
          json['total_verses'] ?? json['numberOfAyahs'] ?? ayahs.length ?? 0,
      revelationType: json['type'] ?? json['revelationType'],
      ayahs: ayahs,
    );
  }

  Map<String, dynamic> toMap() => {
        'number': number,
        'name': arName,
        'englishName': enName,
        'englishNameTranslation': enNameTranslation,
        'revelationType': revelationType,
        // 'ayahs': ayahs.map((e) => e.toJson()).toList(),
      };
}
