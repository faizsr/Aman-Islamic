import 'package:aman_mobile/src/features/calendar/data/models/gregorian_date_model.dart';
import 'package:aman_mobile/src/features/calendar/data/models/hijri_date_model.dart';
import 'package:hive_ce_flutter/adapters.dart';

part 'date_model.g.dart';

@HiveType(typeId: 7)
class Date {
  @HiveField(0)
  final String readable;
  @HiveField(1)
  final String timestamp;
  @HiveField(2)
  final Gregorian gregorian;
  @HiveField(3)
  final Hijri hijri;

  Date({
    required this.readable,
    required this.timestamp,
    required this.gregorian,
    required this.hijri,
  });

  factory Date.fromJson(Map<String, dynamic> json) {
    return Date(
      readable: json['readable'],
      timestamp: json['timestamp'],
      gregorian: Gregorian.fromJson(json['gregorian']),
      hijri: Hijri.fromJson(json['hijri']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'readable': readable,
      'timestamp': timestamp,
      'gregorian': gregorian.toJson(),
      'hijri': hijri.toJson(),
    };
  }
}
