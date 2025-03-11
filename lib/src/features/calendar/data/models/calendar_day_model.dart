import 'package:aman_mobile/src/features/calendar/data/models/date_model.dart';
import 'package:aman_mobile/src/features/home/data/models/timings_model.dart';

class CalendarModel {
  final Map<String, List<DailyPrayer>> monthlyPrayers;

  CalendarModel({this.monthlyPrayers = const {}});

  factory CalendarModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<DailyPrayer>> monthlyData = {};

    json.forEach((key, value) {
      if (value is List) {
        monthlyData[key] = value.map((e) => DailyPrayer.fromJson(e)).toList();
      }
    });

    return CalendarModel(monthlyPrayers: monthlyData);
  }

  Map<String, dynamic> toJson() {
    return monthlyPrayers.map((key, value) =>
        MapEntry(key, value.map((prayer) => prayer.toJson()).toList()));
  }
}

class DailyPrayer {
  final Timings? timings;
  final Date? date;
  final Meta? meta;

  DailyPrayer({
    this.timings,
    this.date,
    this.meta,
  });

  factory DailyPrayer.fromJson(Map<String, dynamic> json) {
    return DailyPrayer(
      timings: Timings.fromJson(json['timings']),
      date: Date.fromJson(json['date']),
      meta: Meta.fromJson(json['meta']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timings': timings?.toJson() ?? {},
      'date': date?.toJson() ?? {},
      'meta': meta?.toJson() ?? {},
    };
  }
}

class Meta {
  final double latitude;
  final double longitude;
  final String timezone;
  final Map<String, dynamic> method;
  final String latitudeAdjustmentMethod;
  final String midnightMode;
  final String school;
  final Map<String, int> offset;

  Meta({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.method,
    required this.latitudeAdjustmentMethod,
    required this.midnightMode,
    required this.school,
    required this.offset,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      latitude: json['latitude'],
      longitude: json['longitude'],
      timezone: json['timezone'],
      method: json['method'],
      latitudeAdjustmentMethod: json['latitudeAdjustmentMethod'],
      midnightMode: json['midnightMode'],
      school: json['school'],
      offset: Map<String, int>.from(json['offset']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'timezone': timezone,
      'method': method,
      'latitudeAdjustmentMethod': latitudeAdjustmentMethod,
      'midnightMode': midnightMode,
      'school': school,
      'offset': offset,
    };
  }
}
