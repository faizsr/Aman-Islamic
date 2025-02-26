class RewardCalendarModel {
  final String prayer;
  final bool isFasting;
  final bool isRamadan;
  final bool sunnah;
  final bool quran;
  final bool hadith;
  final bool hajj;
  final bool tasbih;
  bool fajr;
  bool dhuhr;
  bool asr;
  bool maghrib;
  bool isha;
  final num quranTime;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime? createdAt;

  RewardCalendarModel({
    this.prayer = '',
    this.isFasting = false,
    this.isRamadan = false,
    this.sunnah = false,
    this.quran = false,
    this.hadith = false,
    this.hajj = false,
    this.tasbih = false,
    this.fajr = false,
    this.dhuhr = false,
    this.asr = false,
    this.maghrib = false,
    this.isha = false,
    this.quranTime = 0,
    this.startDate,
    this.endDate,
    this.createdAt,
  });

  factory RewardCalendarModel.fromJson(Map<String, dynamic> json) {
    return RewardCalendarModel(
      isFasting: json['isFasting'] ?? false,
      isRamadan: json['isRamadan'] ?? false,
      sunnah: json['sunnah'] ?? false,
      quran: json['quran'] ?? false,
      hadith: json['hadith'] ?? false,
      hajj: json['hajj'] ?? false,
      tasbih: json['tasbih'] ?? false,
      fajr: json['fajr'] ?? false,
      dhuhr: json['dhuhr'] ?? false,
      asr: json['asr'] ?? false,
      maghrib: json['maghrib'] ?? false,
      isha: json['isha'] ?? false,
      quranTime: json['quranTime'] ?? 0,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'isFasting': isFasting,
        'isRamadan': isRamadan,
        'sunnah': sunnah,
        'quran': quran,
        'hadith': hadith,
        'hajj': hajj,
        'tasbih': tasbih,
        'fajr': fajr,
        'dhuhr': dhuhr,
        'asr': asr,
        'maghrib': maghrib,
        'isha': isha,
        'startDate': startDate,
        'endDate': endDate,
        'createdAt': createdAt,
      };
}
