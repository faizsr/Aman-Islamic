import 'package:aman_mobile/src/features/home/data/models/designation_model.dart';

class Gregorian {
  Gregorian({
    required this.date,
    required this.format,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
    required this.designation,
  });

  final String? date;
  final String? format;
  final String? day;
  final GregorianWeekday? weekday;
  final GregorianMonth? month;
  final String? year;
  final Designation? designation;

  Gregorian copyWith({
    String? date,
    String? format,
    String? day,
    GregorianWeekday? weekday,
    GregorianMonth? month,
    String? year,
    Designation? designation,
  }) {
    return Gregorian(
      date: date ?? this.date,
      format: format ?? this.format,
      day: day ?? this.day,
      weekday: weekday ?? this.weekday,
      month: month ?? this.month,
      year: year ?? this.year,
      designation: designation ?? this.designation,
    );
  }

  factory Gregorian.fromJson(Map<String, dynamic> json) {
    return Gregorian(
      date: json["date"],
      format: json["format"],
      day: json["day"],
      weekday: json["weekday"] == null
          ? null
          : GregorianWeekday.fromJson(json["weekday"]),
      month:
          json["month"] == null ? null : GregorianMonth.fromJson(json["month"]),
      year: json["year"],
      designation: json["designation"] == null
          ? null
          : Designation.fromJson(json["designation"]),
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
      };
}

class GregorianMonth {
  GregorianMonth({
    required this.number,
    required this.en,
  });

  final int? number;
  final String? en;

  GregorianMonth copyWith({
    int? number,
    String? en,
  }) {
    return GregorianMonth(
      number: number ?? this.number,
      en: en ?? this.en,
    );
  }

  factory GregorianMonth.fromJson(Map<String, dynamic> json) {
    return GregorianMonth(
      number: json["number"],
      en: json["en"],
    );
  }

  Map<String, dynamic> toJson() => {
        "number": number,
        "en": en,
      };
}

class GregorianWeekday {
  GregorianWeekday({
    required this.en,
  });

  final String? en;

  GregorianWeekday copyWith({
    String? en,
  }) {
    return GregorianWeekday(
      en: en ?? this.en,
    );
  }

  factory GregorianWeekday.fromJson(Map<String, dynamic> json) {
    return GregorianWeekday(en: json["en"]);
  }

  Map<String, dynamic> toJson() => {"en": en};
}
