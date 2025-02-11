class CalenderModel {
  final Map<String, List<DailyPrayer>> monthlyPrayers;

  CalenderModel({this.monthlyPrayers = const {}});

  factory CalenderModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<DailyPrayer>> monthlyData = {};

    json.forEach((key, value) {
      if (value is List) {
        monthlyData[key] = value.map((e) => DailyPrayer.fromJson(e)).toList();
      }
    });

    return CalenderModel(monthlyPrayers: monthlyData);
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

class Timings {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String sunset;
  final String maghrib;
  final String isha;
  final String imsak;
  final String midnight;
  final String firstthird;
  final String lastthird;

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
      fajr: json['Fajr'],
      sunrise: json['Sunrise'],
      dhuhr: json['Dhuhr'],
      asr: json['Asr'],
      sunset: json['Sunset'],
      maghrib: json['Maghrib'],
      isha: json['Isha'],
      imsak: json['Imsak'],
      midnight: json['Midnight'],
      firstthird: json['Firstthird'],
      lastthird: json['Lastthird'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Fajr': fajr,
      'Sunrise': sunrise,
      'Dhuhr': dhuhr,
      'Asr': asr,
      'Sunset': sunset,
      'Maghrib': maghrib,
      'Isha': isha,
      'Imsak': imsak,
      'Midnight': midnight,
      'Firstthird': firstthird,
      'Lastthird': lastthird,
    };
  }
}

class Date {
  final String readable;
  final String timestamp;
  final Gregorian gregorian;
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

class Gregorian {
  final String date;
  final String format;
  final String day;
  final Map<String, String> weekday;
  final Map<String, dynamic> month;
  final String year;
  final Map<String, String> designation;

  Gregorian({
    required this.date,
    required this.format,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
    required this.designation,
  });

  factory Gregorian.fromJson(Map<String, dynamic> json) {
    return Gregorian(
      date: json['date'],
      format: json['format'],
      day: json['day'],
      weekday: Map<String, String>.from(json['weekday']),
      month: json['month'],
      year: json['year'],
      designation: Map<String, String>.from(json['designation']),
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
    };
  }
}

class Hijri {
  final String date;
  final String format;
  final String day;
  final Map<String, String> weekday;
  final Map<String, dynamic> month;
  final String year;
  final Map<String, String> designation;
  final List<dynamic> holidays;
  final List<dynamic> adjustedHolidays;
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
