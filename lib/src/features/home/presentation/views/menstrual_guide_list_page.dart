import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenstrualGuidePage extends StatefulWidget {
  const MenstrualGuidePage({super.key});

  @override
  State<MenstrualGuidePage> createState() => _MenstrualGuidePageState();
}

class _MenstrualGuidePageState extends State<MenstrualGuidePage> {
  List<Map<String, dynamic>> tipsList = [
    {
      'text': 'Stay Warm',
      'data': AppAssets.stayWarmMenstrualTip,
      'image': AppAssets.stayWarmMenstrualTipImg,
    },
    {
      'text': 'Exercise',
      'data': AppAssets.exerciseMenstrualTip,
      'image': AppAssets.exerciseMenstrualTipImg,
    },
    {
      'text': 'Hygiene',
      'data': AppAssets.hygieneMenstrualTip,
      'image': AppAssets.hygieneMenstrualTipImg,
    },
    {
      'text': 'Hydrate',
      'data': AppAssets.hydrateMenstrualTip,
      'image': AppAssets.hydrateMenstrualTipImg,
    },
    {
      'text': 'Meditate',
      'data': AppAssets.meditateMenstrualTip,
      'image': AppAssets.meditateMenstrualTipImg,
    },
    {
      'text': 'Herbal Support',
      'data': AppAssets.herbalMenstrualTip,
      'image': AppAssets.herbalMenstrualTipImg,
    },
    {
      'text': 'Healthy Diet',
      'data': AppAssets.healthyMenstrualTip,
      'image': AppAssets.healthyMenstrualTipImg,
    },
    {
      'text': 'Prioritize Rest',
      'data': AppAssets.restMenstrualTip,
      'image': AppAssets.restMenstrualTipImg,
    },
  ];

  List<Map<String, dynamic>> guideList = [
    {
      'text': 'Prolonged Menstrual Bleeding: What You Need To Know?',
      'data': AppAssets.menstrualGuide1,
      'image': AppAssets.menstrualGuide1Img,
    },
    {
      'text': 'Say Goodbye to the Period Cramps!',
      'data': AppAssets.menstrualGuide2,
      'image': AppAssets.menstrualGuide2Img,
    },
    {
      'text': 'Easy Ways to Keep Yourself Stress-Free During Periods',
      'data': AppAssets.menstrualGuide3,
      'image': AppAssets.menstrualGuide3Img,
    },
  ];

  String title1 = 'Tips for Women during Periods';
  String title2 = 'Your Heath & Spiritual Guide';

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    TextStyle? style = Theme.of(context)
        .textTheme
        .titleSmall
        ?.copyWith(fontFamily: sfPro, color: AppColors.white);

    return Scaffold(
      appBar: CustomAppbar(
        title: 'Menstrual Guide',
        border: true,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(title1, style: Theme.of(context).textTheme.titleMedium),
          ),
          buildTipsHorizontalList(w, style),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Text(title2, style: Theme.of(context).textTheme.titleMedium),
          ),
          buildGuideList(w, style)
        ],
      ),
    );
  }

  ListView buildGuideList(double w, TextStyle? style) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: guideList.length,
      padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => vSpace16,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => Get.toNamed(
            AppRouterConstants.menstrualGuideDetail,
            arguments: {
              'title': title2,
              'image': guideList[index]['image'],
              'data': guideList[index]['data']
            },
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 220,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      guideList[index]['image'],
                      fit: BoxFit.cover,
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: w,
                      padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.black.withValues(alpha: 0.05),
                            AppColors.black.withValues(alpha: 0.8),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Text(guideList[index]['text'], style: style),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  SizedBox buildTipsHorizontalList(double w, TextStyle? style) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        itemCount: tipsList.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
        separatorBuilder: (context, index) => hSpace16,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Get.toNamed(
              AppRouterConstants.menstrualGuideDetail,
              arguments: {
                'title': title1,
                'image': tipsList[index]['image'],
                'data': tipsList[index]['data']
              },
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                width: w / 3.3,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        tipsList[index]['image'],
                        fit: BoxFit.cover,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.black.withValues(alpha: 0.05),
                              AppColors.black.withValues(alpha: 0.8),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Text(tipsList[index]['text'], style: style),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
