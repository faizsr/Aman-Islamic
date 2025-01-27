import 'package:aman_mobile/src/features/home/data/models/date_model.dart';
import 'package:aman_mobile/src/features/home/data/models/timings_model.dart';

class CalenderModel {
  CalenderModel({
    required this.data,
  });

  final Map<String, List<Datum>> data;

  factory CalenderModel.fromJson(Map<String, dynamic> json) {
    return CalenderModel(
      data: Map.from(json["data"]).map((k, v) => MapEntry<String, List<Datum>>(
          k,
          v == null ? [] : List<Datum>.from(v!.map((x) => Datum.fromJson(x))))),
    );
  }

  Map<String, dynamic> toJson() => {
        "data": Map.from(data).map((k, v) =>
            MapEntry<String, dynamic>(k, v.map((x) => x?.toJson()).toList())),
      };
}

class Datum {
  Datum({
    required this.timings,
    required this.date,
  });

  final Timings? timings;
  final Date? date;

  Datum copyWith({
    Timings? timings,
    Date? date,
  }) {
    return Datum(
      timings: timings ?? this.timings,
      date: date ?? this.date,
    );
  }

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      timings:
          json["timings"] == null ? null : Timings.fromJson(json["timings"]),
      date: json["date"] == null ? null : Date.fromJson(json["date"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "timings": timings?.toJson(),
        "date": date?.toJson(),
      };
}
