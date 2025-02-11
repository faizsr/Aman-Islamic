import 'package:aman_mobile/src/features/calender/data/models/gregorian_date_model.dart';
import 'package:aman_mobile/src/features/calender/data/models/hijri_date_model.dart';

class Date {
  final String? readable;
  final String? timestamp;
  final Gregorian? gregorian;
  final Hijri? hijri;

  Date({
    required this.readable,
    required this.timestamp,
    required this.gregorian,
    required this.hijri,
  });

  Date copyWith({
    String? readable,
    String? timestamp,
    Gregorian? gregorian,
    Hijri? hijri,
  }) {
    return Date(
      readable: readable ?? this.readable,
      timestamp: timestamp ?? this.timestamp,
      gregorian: gregorian ?? this.gregorian,
      hijri: hijri ?? this.hijri,
    );
  }

  factory Date.fromJson(Map<String, dynamic> json) {
    return Date(
      readable: json["readable"],
      timestamp: json["timestamp"],
      gregorian: json["gregorian"] == null
          ? null
          : Gregorian.fromJson(json["gregorian"]),
      hijri: json["hijri"] == null ? null : Hijri.fromJson(json["hijri"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "readable": readable,
        "timestamp": timestamp,
        "gregorian": gregorian?.toJson(),
        "hijri": hijri?.toJson(),
      };
}
