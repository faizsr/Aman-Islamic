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
