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