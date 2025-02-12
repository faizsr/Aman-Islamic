import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';

class HadithModel {
  final int id;
  final String hadithNo;
  final String enNarrator;
  final String urNarrator;
  final String hadithEn;
  final String hadithUr;
  final String hadithAr;
  final String headingEn;
  final String headingUr;
  final String headingAr;
  final String chapterId;
  final String bookSlug;
  final String volume;
  final String status;
  final HadithBookModel hadithBook;
  final HadithChapterModel hadithChapter;

  HadithModel({
    this.id = 0,
    required this.hadithNo,
    required this.enNarrator,
    required this.urNarrator,
    required this.hadithEn,
    required this.hadithUr,
    required this.hadithAr,
    required this.headingEn,
    required this.headingUr,
    required this.headingAr,
    required this.chapterId,
    required this.bookSlug,
    required this.volume,
    required this.status,
    required this.hadithBook,
    required this.hadithChapter,
  });

  factory HadithModel.fromJson(Map<String, dynamic> json) {
    return HadithModel(
      id: json["id"],
      hadithNo: json["hadithNumber"] ?? '',
      enNarrator: json["englishNarrator"] ?? '',
      urNarrator: json["urduNarrator"] ?? '',
      hadithEn: json["hadithEnglish"] ?? '',
      hadithUr: json["hadithUrdu"] ?? '',
      hadithAr: json["hadithArabic"] ?? '',
      headingEn: json["headingEnglish"] ?? '',
      headingUr: json["headingUrdu"] ?? '',
      headingAr: json["headingArabic"] ?? '',
      chapterId: json["chapterId"] ?? '',
      bookSlug: json["bookSlug"] ?? '',
      volume: json["volume"] ?? '',
      status: json["status"] ?? '',
      hadithBook: HadithBookModel.fromJson(json['book']),
      hadithChapter: HadithChapterModel.fromJson(json['chapter']),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "hadithNumber": hadithNo,
        "englishNarrator": enNarrator,
        "urduNarrator": urNarrator,
        "hadithEnglish": hadithEn,
        "hadithUrdu": hadithUr,
        "hadithArabic": hadithAr,
        "headingEnglish": headingEn,
        "headingUrdu": headingUr,
        "headingArabic": headingAr,
        "chapterId": chapterId,
        "bookSlug": bookSlug,
        "volume": volume,
        "status": status,
        "book": hadithBook.toJson(),
        "chapter": hadithChapter.toJson(),
      };
}
