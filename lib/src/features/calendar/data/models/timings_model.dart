import 'package:hive_ce_flutter/adapters.dart';

part 'timings_model.g.dart';

@HiveType(typeId: 10)
class Timings {
  @HiveField(0)
  final String? fajr;
  @HiveField(1)
  final String? sunrise;
  @HiveField(2)
  final String? dhuhr;
  @HiveField(3)
  final String? asr;
  @HiveField(4)
  final String? sunset;
  @HiveField(5)
  final String? maghrib;
  @HiveField(6)
  final String? isha;
  @HiveField(7)
  final String? imsak;
  @HiveField(8)
  final String? midnight;
  @HiveField(9)
  final String? firstthird;
  @HiveField(10)
  final String? lastthird;

  Timings({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.sunset,
    required this.maghrib,
    required this.isha,
    required this.imsak,
    required this.midnight,
    required this.firstthird,
    required this.lastthird,
  });

  factory Timings.fromJson(Map<String, dynamic> json) {
    return Timings(
      fajr: json["Fajr"],
      sunrise: json["Sunrise"],
      dhuhr: json["Dhuhr"],
      asr: json["Asr"],
      sunset: json["Sunset"],
      maghrib: json["Maghrib"],
      isha: json["Isha"],
      imsak: json["Imsak"],
      midnight: json["Midnight"],
      firstthird: json["Firstthird"],
      lastthird: json["Lastthird"],
    );
  }

  Map<String, dynamic> toJson() => {
        "Fajr": fajr,
        "Sunrise": sunrise,
        "Dhuhr": dhuhr,
        "Asr": asr,
        "Maghrib": maghrib,
        "Isha": isha,
        // "Imsak": imsak,
        // "Midnight": midnight,
        // "Firstthird": firstthird,
        // "Lastthird": lastthird,
      };
}
