class HadithChapterModel {
  final int id;
  final String chapterNo;
  final String chapterEn;
  final String chapterUr;
  final String chapterAr;
  final String bookSlug;

  HadithChapterModel({
    this.id = 0,
    this.chapterNo = '',
    this.chapterEn = '',
    this.chapterUr = '',
    this.chapterAr = '',
    this.bookSlug = '',
  });

  factory HadithChapterModel.fromJson(Map<String, dynamic> json) {
    return HadithChapterModel(
      id: json['id'],
      chapterNo: json['chapterNumber'] ?? '',
      chapterEn: json['chapterEnglish'] ?? '',
      chapterUr: json['chapterUrdu'] ?? '',
      chapterAr: json['chapterArabic'] ?? '',
      bookSlug: json['bookSlug'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'chapterNumber': chapterNo,
        'chapterEnglish': chapterEn,
        'chapterUrdu': chapterUr,
        'chapterArabic': chapterAr,
        'bookSlug': bookSlug,
      };
}
