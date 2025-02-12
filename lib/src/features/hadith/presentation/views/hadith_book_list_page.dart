import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/hadith/presentation/controllers/hadith_controller.dart';
import 'package:aman_mobile/src/features/hadith/presentation/widgets/hadith_book_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HadithBookListPage extends StatelessWidget {
  const HadithBookListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hadithCtlr = Get.find<HadithController>();

    return Scaffold(
      appBar: CustomAppbar(
        border: false,
        centerTitle: true,
        bgColor: AppColors.white,
        title: 'Hadith Collections',
      ),
      body: Obx(() {
        if (hadithCtlr.isLoading.value) {
          return const KCircularLoading();
        }
        return ListView.separated(
          itemCount: hadithCtlr.books.length,
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          separatorBuilder: (context, index) => vSpace12,
          itemBuilder: (context, index) {
            final book = hadithCtlr.books[index];
            final bookCoverImg = hadithCtlr.booksCoverImgs[index];
            return HadithBookTile(hadithBook: book, coverImage: bookCoverImg);
          },
        );
      }),
    );
  }
}
