import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/presentation/controllers/hadith_controller.dart';
import 'package:aman_mobile/src/features/hadith/presentation/widgets/hadith_chapter_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HadithChapterListPage extends StatefulWidget {
  const HadithChapterListPage({super.key});

  @override
  State<HadithChapterListPage> createState() => _HadithChapterListPageState();
}

class _HadithChapterListPageState extends State<HadithChapterListPage> {
  final hadithCtlr = Get.find<HadithController>();
  final book = Get.arguments as HadithBookModel;

  @override
  void initState() {
    hadithCtlr.fetchAllChapters(book.bookSlug);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: book.bookName,
        border: false,
        bgColor: AppColors.white,
        centerTitle: true,
      ),
      body: Obx(() {
        if (hadithCtlr.isLoading2.value) {
          return const KCircularLoading();
        }
        return ListView.separated(
          itemCount: hadithCtlr.chapters.length,
          separatorBuilder: (context, index) => vSpace4,
          itemBuilder: (context, index) {
            final chapter = hadithCtlr.chapters[index];
            return HadithChapterTile(chapter: chapter);
          },
        );
      }),
    );
  }
}
