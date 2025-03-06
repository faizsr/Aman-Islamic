import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/presentation/controllers/hadith_controller.dart';
import 'package:aman_mobile/src/features/hadith/presentation/widgets/hadiths_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HadithsListPage extends StatefulWidget {
  const HadithsListPage({super.key});

  @override
  State<HadithsListPage> createState() => _HadithsListPageState();
}

class _HadithsListPageState extends State<HadithsListPage> {
  final scrollController = ScrollController();
  final hadithCtlr = Get.find<HadithController>();
  final authCtlr = Get.find<AuthController>();
  final chapter = Get.arguments as HadithChapterModel;

  @override
  void initState() {
    scrollController.addListener(() {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent) {
        // checking logged in status
        if (authCtlr.loggedInStatus.value) hadithCtlr.addToCalender();
      }
    });
    hadithCtlr.fetchAllHadiths(chapter.bookSlug, chapter.chapterNo);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: chapter.chapterEn,
        bgColor: AppColors.white,
        border: false,
        centerTitle: true,
      ),
      body: Obx(() {
        if (hadithCtlr.isLoading3.value) {
          return const KCircularLoading();
        }
        return ListView.separated(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          itemCount: hadithCtlr.hadiths.length,
          separatorBuilder: (context, index) => vSpace16,
          itemBuilder: (context, index) {
            final hadith = hadithCtlr.hadiths[index];
            return HadithsTile(index: index, hadith: hadith);
          },
        );
      }),
    );
  }
}
