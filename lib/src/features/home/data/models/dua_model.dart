class DuaModel {
  final String title;
  final String arabic;
  final String latin;
  final String translation;
  final String benefits;
  final String source;

  DuaModel({
    required this.title,
    required this.arabic,
    required this.latin,
    required this.translation,
    required this.benefits,
    required this.source,
  });

  factory DuaModel.fromJson(Map<String, dynamic> json) {
    return DuaModel(
      title: json['title'],
      arabic: json['arabic'],
      latin: json['latin'],
      translation: json['translation'],
      benefits: json['benefits'] ?? json['fawaid'] ?? '',
      source: json['source'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'arabic': arabic,
        'latin': latin,
        'translation': translation,
        'benefits': benefits,
        'fawaid': benefits,
        'source': source,
      };
}

enum DuaType {
  dailyDua,
  essentialDua,
  dikrAfterSalah,
  morningDikr,
  eveningDikr,
}
