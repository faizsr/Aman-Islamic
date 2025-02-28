import 'package:aman_mobile/src/core/common/bulleted_text.dart';
import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/prayer/data/models/hajj_and_ummrah_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum IntroductionType { hajj, umrah }

class IntroductionPage extends StatelessWidget {
  const IntroductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final type = Get.arguments as IntroductionType;
    final isHajj = type == IntroductionType.hajj;
    final data = loadHajjAndUmrahData();

    final subTitleStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
        color: AppColors.green.withValues(alpha: 0.4),
        fontFamily: sfPro,
        fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: CustomAppbar(
        title: isHajj ? 'Introduction to Hajj' : 'Introduction to Ummrah',
        bgColor: AppColors.white,
        borderLight: true,
        centerTitle: true,
      ),
      body: isHajj
          ? buildHajjIntroduction(data, context, subTitleStyle)
          : buildUmrahIndroduction(data, context, subTitleStyle),
    );
  }

  ListView buildHajjIntroduction(
    HajjAndUmrahData data,
    BuildContext context,
    TextStyle? subTitleStyle,
  ) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          data.hajjKnowledge.introduction,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.normal),
        ),
        vSpace12,
        Text(
          'PILLERS OF HAJJ',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            data.hajjKnowledge.pillarsOfHajj.length,
            (index) {
              return BulletText(data.hajjKnowledge.pillarsOfHajj[index]);
            },
          ),
        ),
        vSpace20,
        Text(
          'TYPES OF HAJJ',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          children: List.generate(
            data.hajjKnowledge.typesOfHajj.length,
            (index) {
              final key = data.hajjKnowledge.typesOfHajj.keys.toList()[index];
              final value =
                  data.hajjKnowledge.typesOfHajj.values.toList()[index];
              return BulletText('$key - $value');
            },
          ),
        ),
        vSpace20,
        Text(
          'IMPORTANT LOCATIONS',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          children: List.generate(
            data.hajjKnowledge.importantLocations.length,
            (index) {
              final key =
                  data.hajjKnowledge.importantLocations.keys.toList()[index];
              final value =
                  data.hajjKnowledge.importantLocations.values.toList()[index];
              return BulletText('$key - $value');
            },
          ),
        ),
        vSpace20,
        Text(
          'STEPS TO PERFORM HAJJ',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            data.hajjKnowledge.stepByStepGuide.length,
            (index) {
              return BulletText(data.hajjKnowledge.stepByStepGuide[index]);
            },
          ),
        ),
      ],
    );
  }

  ListView buildUmrahIndroduction(
    HajjAndUmrahData data,
    BuildContext context,
    TextStyle? subTitleStyle,
  ) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          data.umrahKnowledge.introduction,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.normal),
        ),
        vSpace12,
        Text(
          'PILLERS OF UMRAH',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            data.umrahKnowledge.pillarsOfUmrah.length,
            (index) {
              return BulletText(data.umrahKnowledge.pillarsOfUmrah[index]);
            },
          ),
        ),
        vSpace20,
        Text(
          'STEPS TO PERFORM UMRAH',
          style: subTitleStyle,
        ),
        vSpace4,
        Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            data.umrahKnowledge.stepByStepGuide.length,
            (index) {
              return BulletText(data.umrahKnowledge.stepByStepGuide[index]);
            },
          ),
        ),
      ],
    );
  }
}
