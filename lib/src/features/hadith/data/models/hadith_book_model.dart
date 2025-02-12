class HadithBookModel {
  final int id;
  final String bookName;
  final String writerName;
  final String bookSlug;
  final String hadithsCount;
  final String chaptersCount;

  HadithBookModel({
    this.id = 0,
    this.bookName = '',
    this.writerName = '',
    this.bookSlug = '',
    this.hadithsCount = '',
    this.chaptersCount = '',
  });

  factory HadithBookModel.fromJson(Map<String, dynamic> json) {
    return HadithBookModel(
      id: json['id'] ?? '',
      bookName: json['bookName'] ?? '',
      writerName: json['writerName'] ?? '',
      bookSlug: json['bookSlug'] ?? '',
      hadithsCount: json['hadiths_count'] ?? '0',
      chaptersCount: json['chapters_count'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bookName': bookName,
        'writerName': writerName,
        'bookSlug': bookSlug,
        'hadiths_count': hadithsCount,
        'chapters_count': chaptersCount,
      };
}
