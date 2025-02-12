class NamesModel {
  final String name;
  final String transliteration;
  final int number;
  final String meaning;
  final String desc;

  NamesModel({
    required this.name,
    required this.transliteration,
    required this.number,
    required this.meaning,
    required this.desc,
  });

  factory NamesModel.fromJson(Map<String, dynamic> json) {
    return NamesModel(
      name: json['name'],
      transliteration: json['transliteration'],
      number: json['number'],
      meaning: json['en']['meaning'],
      desc: json['en']['desc'],
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'transliteration': transliteration,
        'number': number,
        'meaning': meaning,
        'desc': desc,
      };
}
