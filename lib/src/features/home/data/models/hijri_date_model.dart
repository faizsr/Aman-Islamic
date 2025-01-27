import 'package:aman_mobile/src/features/home/data/models/designation_model.dart';

class Hijri {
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
  });

  final String? date;
  final String? format;
  final String? day;
  final HijriWeekday? weekday;
  final HijriMonth? month;
  final String? year;
  final Designation? designation;
  final List<String> holidays;
  final List<dynamic> adjustedHolidays;

  Hijri copyWith({
    String? date,
    String? format,
    String? day,
    HijriWeekday? weekday,
    HijriMonth? month,
    String? year,
    Designation? designation,
    List<String>? holidays,
    List<dynamic>? adjustedHolidays,
  }) {
    return Hijri(
      date: date ?? this.date,
      format: format ?? this.format,
      day: day ?? this.day,
      weekday: weekday ?? this.weekday,
      month: month ?? this.month,
      year: year ?? this.year,
      designation: designation ?? this.designation,
      holidays: holidays ?? this.holidays,
      adjustedHolidays: adjustedHolidays ?? this.adjustedHolidays,
    );
  }

  factory Hijri.fromJson(Map<String, dynamic> json) {
    return Hijri(
      date: json["date"],
      format: json["format"],
      day: json["day"],
      weekday: json["weekday"] == null
          ? null
          : HijriWeekday.fromJson(json["weekday"]),
      month: json["month"] == null ? null : HijriMonth.fromJson(json["month"]),
      year: json["year"],
      designation: json["designation"] == null
          ? null
          : Designation.fromJson(json["designation"]),
      holidays: json["holidays"] == null
          ? []
          : List<String>.from(json["holidays"]!.map((x) => x)),
      adjustedHolidays: json["adjustedHolidays"] == null
          ? []
          : List<dynamic>.from(json["adjustedHolidays"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "date": date,
        "format": format,
        "day": day,
        "weekday": weekday?.toJson(),
        "month": month?.toJson(),
        "year": year,
        "designation": designation?.toJson(),
        "holidays": holidays.map((x) => x).toList(),
        "adjustedHolidays": adjustedHolidays.map((x) => x).toList(),
      };
}

class HijriMonth {
  HijriMonth({
    required this.number,
    required this.en,
    required this.ar,
    required this.days,
  });

  final int? number;
  final String? en;
  final String? ar;
  final int? days;

  HijriMonth copyWith({
    int? number,
    String? en,
    String? ar,
    int? days,
  }) {
    return HijriMonth(
      number: number ?? this.number,
      en: en ?? this.en,
      ar: ar ?? this.ar,
      days: days ?? this.days,
    );
  }

  factory HijriMonth.fromJson(Map<String, dynamic> json) {
    return HijriMonth(
      number: json["number"],
      en: json["en"],
      ar: json["ar"],
      days: json["days"],
    );
  }

  Map<String, dynamic> toJson() => {
        "number": number,
        "en": en,
        "ar": ar,
        "days": days,
      };
}

class HijriWeekday {
  HijriWeekday({
    required this.en,
    required this.ar,
  });

  final String? en;
  final String? ar;

  HijriWeekday copyWith({
    String? en,
    String? ar,
  }) {
    return HijriWeekday(
      en: en ?? this.en,
      ar: ar ?? this.ar,
    );
  }

  factory HijriWeekday.fromJson(Map<String, dynamic> json) {
    return HijriWeekday(
      en: json["en"],
      ar: json["ar"],
    );
  }

  Map<String, dynamic> toJson() => {
        "en": en,
        "ar": ar,
      };
}
