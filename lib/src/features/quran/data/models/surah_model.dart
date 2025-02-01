class SurahModel {
  final int number;
  final String arName;
  final String enName;
  final String enNameTranslation;
  final int numberOfAyahs;
  final String revelationType;

  SurahModel({
    required this.number,
    required this.arName,
    required this.enName,
    required this.enNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json['number'],
      arName: json['name'],
      enName: json['englishName'],
      enNameTranslation: json['englishNameTranslation'],
      numberOfAyahs: json['numberOfAyahs'],
      revelationType: json['revelationType'],
    );
  }

  Map<String, dynamic> toMap() => {
        'number': number,
        'name': arName,
        'englishName': enName,
        'englishNameTranslation': enNameTranslation,
        'numberOfAyahs': numberOfAyahs,
        'revelationType': revelationType,
      };
}
