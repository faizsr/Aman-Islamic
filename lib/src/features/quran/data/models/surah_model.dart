import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';

class SurahModel {
  final int number;
  final String arName;
  final String enName;
  final String enNameTranslation;
  final int numberOfAyahs;
  final String revelationType;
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

    return SurahModel(
      number: json['number'],
      arName: json['name'],
      enName: json['englishName'],
      enNameTranslation: json['englishNameTranslation'],
      numberOfAyahs: json['numberOfAyahs'] ?? ayahs.length,
      revelationType: json['revelationType'],
      ayahs: ayahs,
    );
  }

  Map<String, dynamic> toMap() => {
        'number': number,
        'name': arName,
        'englishName': enName,
        'englishNameTranslation': enNameTranslation,
        'revelationType': revelationType,
      };
}
