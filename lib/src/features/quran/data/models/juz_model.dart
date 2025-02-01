class JuzModel {
  final int surah;
  String surahArName;
  String surahEnName;
  final int ayah;

  JuzModel({
    required this.surah,
    this.surahArName = '',
    this.surahEnName = '',
    required this.ayah,
  });

  factory JuzModel.fromJson(Map<String, dynamic> json) {
    return JuzModel(
      surah: json['surah'],
      ayah: json['ayah'],
    );
  }
}
