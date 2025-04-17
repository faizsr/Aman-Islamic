import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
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
  final hadithCtlr = Get.find<HadithController>();
  final authCtlr = Get.find<AuthController>();
  final scrollController = ScrollController();
  final arguments = Get.arguments;

  late HadithChapterModel chapter;

  @override
  void initState() {
    chapter = arguments['chapter'];
    scrollController.addListener(() {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent) {
        // checking logged in status
        if (authCtlr.loggedInStatus.value) hadithCtlr.addToCalendar();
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
        border: false,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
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
