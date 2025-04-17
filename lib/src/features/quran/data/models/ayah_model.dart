import 'package:hive_ce_flutter/adapters.dart';

part 'ayah_model.g.dart';

@HiveType(typeId: 3)
class AyahModel {
  @HiveField(0)
  final int number;
  @HiveField(1)
  final String text;
  @HiveField(2)
  final String audio;
  @HiveField(3)
  final int numberInSurah;
  @HiveField(4)
  final int juz;
  @HiveField(5)
  final int manzil;
  @HiveField(6)
  final int page;
  @HiveField(7)
  final int ruku;
  @HiveField(8)
  final int hizbQuarter;

  AyahModel({
    required this.number,
    this.text = '',
    this.audio = '',
    required this.numberInSurah,
    required this.juz,
    required this.manzil,
    required this.page,
    required this.ruku,
    required this.hizbQuarter,
  });

    factory AyahModel.fromJson(Map<String, dynamic> json) {
      return AyahModel(
        number: json['id'] ?? json['number'] ?? 0,
        text: json['transliteration'] ?? json['text'] ?? '',
        audio: json['audio'] ?? '',
        numberInSurah: json['id'] ?? json['numberInSurah'] ?? 0,
        juz: json['juz'] ?? 0,
        manzil: json['manzil'] ?? 0,
        page: json['page'] ?? 0,
        ruku: json['ruku'] ?? 0,
        hizbQuarter: json['hizbQuarter'] ?? 0,
      );
    }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'text': text,
      'audio': audio,
      'numberInSurah': numberInSurah,
      'juz': juz,
      'manzil': manzil,
      'page': page,
      'ruku': ruku,
      'hizbQuarter': hizbQuarter,
    };
  }
}
