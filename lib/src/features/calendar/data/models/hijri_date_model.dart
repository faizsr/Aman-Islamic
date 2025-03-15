import 'package:hive_ce_flutter/adapters.dart';

part 'hijri_date_model.g.dart';

@HiveType(typeId: 9)
class Hijri {
  @HiveField(0)
  final String date;
  @HiveField(1)
  final String format;
  @HiveField(2)
  final String day;
  @HiveField(3)
  final Map<String, String> weekday;
  @HiveField(4)
  final Map<String, dynamic> month;
  @HiveField(5)
  final String year;
  @HiveField(6)
  final Map<String, String> designation;
  @HiveField(7)
  final List<dynamic> holidays;
  @HiveField(8)
  final List<dynamic> adjustedHolidays;
  @HiveField(9)
  final String method;

  Hijri({
    required this.date,
    required this.format,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
    required this.designation,
    required this.holidays,
    required this.adjustedHolidays,
    required this.method,
  });

  factory Hijri.fromJson(Map<String, dynamic> json) {
    return Hijri(
      date: json['date'],
      format: json['format'],
      day: json['day'],
      weekday: Map<String, String>.from(json['weekday']),
      month: json['month'],
      year: json['year'],
      designation: Map<String, String>.from(json['designation']),
      holidays: json['holidays'],
      adjustedHolidays: json['adjustedHolidays'],
      method: json['method'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'format': format,
      'day': day,
      'weekday': weekday,
      'month': month,
      'year': year,
      'designation': designation,
      'holidays': holidays,
      'adjustedHolidays': adjustedHolidays,
      'method': method,
    };
  }
}
