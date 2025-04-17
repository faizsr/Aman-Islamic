class QuranSettings {
  String layout;
  String textRecitor;
  String audioRecitor;
  String audioRecitorName;
  String translatedTextDir;
  double translatedTextFontSize;
  double arTextFontSize;
  double enTextFontSize;

  QuranSettings({
    this.layout = 'all',
    this.textRecitor = 'en.ahmedali',
    this.audioRecitor = 'ar.abdurrahmaansudais',
    this.audioRecitorName = 'Adbul Rahman Al Sudais',
    this.translatedTextDir = 'ltr',
    this.translatedTextFontSize = 16,
    this.arTextFontSize = 22,
    this.enTextFontSize = 16,
  });

  QuranSettings copyWith({
    String? layout,
    String? textRecitor,
    String? audioRecitor,
    String? audioRecitorName,
    String? translatedTextDir,
    double? translatedTextFontSize,
    double? arTextFontSize,
    double? enTextFontSize,
  }) {
    return QuranSettings(
      layout: layout ?? this.layout,
      textRecitor: textRecitor ?? this.textRecitor,
      audioRecitor: audioRecitor ?? this.audioRecitor,
      audioRecitorName: audioRecitorName ?? this.audioRecitorName,
      translatedTextDir: translatedTextDir ?? this.translatedTextDir,
      translatedTextFontSize:
          translatedTextFontSize ?? this.translatedTextFontSize,
      arTextFontSize: arTextFontSize ?? this.arTextFontSize,
      enTextFontSize: enTextFontSize ?? this.enTextFontSize,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'layout': layout,
      'textRecitor': textRecitor,
      'audioRecitor': audioRecitor,
      'fontSize': translatedTextFontSize,
      'arFontSize': arTextFontSize,
      'enFontSize': enTextFontSize,
      'textDirection': translatedTextDir,
    };
  }

  factory QuranSettings.fromJson(Map<String, dynamic> json) {
    return QuranSettings(
      layout: json['layout'],
      textRecitor: json['textRecitor'],
      audioRecitor: json['audioRecitor'],
      translatedTextFontSize: json['fontSize'],
      arTextFontSize: json['arFontSize'],
      enTextFontSize: json['enFontSize'],
      translatedTextDir: json['textDirection'],
    );
  }
}
