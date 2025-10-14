import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:get/route_manager.dart';
import 'package:flutter/material.dart';

class AllFeatureListPage extends StatelessWidget {
  const AllFeatureListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final featureList = [
      _FeatureModel(
        title: 'Quran',
        image: AppAssets.quran,
        onTap: () {
          Get.back();
          indexChangeNotifier.value = 2;
        },
      ),
      _FeatureModel(
        title: 'Duas',
        image: AppAssets.duas,
        onTap: () => Get.toNamed(AppRouterConstants.duas),
      ),
      _FeatureModel(
        title: 'Qibla',
        image: AppAssets.qibla,
        onTap: () => Get.toNamed(AppRouterConstants.qibla),
      ),
      _FeatureModel(
        title: 'Hadith',
        image: AppAssets.hadith,
        onTap: () => Get.toNamed(AppRouterConstants.hadithBooks),
      ),
      _FeatureModel(
        title: 'Store',
        image: AppAssets.store,
        onTap: () => Get.toNamed(AppRouterConstants.store),
      ),
      _FeatureModel(
        title: 'Calendar',
        image: AppAssets.calendar,
        onTap: () => Get.toNamed(AppRouterConstants.calendar),
      ),
      _FeatureModel(
        title: 'Zakat',
        image: AppAssets.zakat,
        onTap: () => Get.toNamed(AppRouterConstants.zakatCalculator),
      ),
      _FeatureModel(
        title: 'Fasting',
        image: AppAssets.fasting,
        onTap: () => Get.toNamed(AppRouterConstants.fasting),
      ),
      _FeatureModel(
        title: 'Tasbih',
        image: AppAssets.tasbih,
        onTap: () => Get.toNamed(AppRouterConstants.tasbih),
      ),
      _FeatureModel(
        title: 'Masjid',
        image: AppAssets.masjid,
        onTap: () => Get.toNamed(AppRouterConstants.masjidLocator),
      ),
      _FeatureModel(
        title: 'Moulid',
        image: AppAssets.moulid,
        onTap: () => Get.toNamed(AppRouterConstants.moulid),
      ),
      _FeatureModel(
        title: 'Menstrual Guide',
        image: AppAssets.menstrualGuide,
        onTap: () => Get.toNamed(AppRouterConstants.menstrualGuide),
      ),
      _FeatureModel(
        title: 'Donation',
        image: AppAssets.donation,
        onTap: () => Get.toNamed(AppRouterConstants.donation),
      ),
      _FeatureModel(
        title: '99 Names',
        image: AppAssets.nintyNinenNames,
        onTap: () => Get.toNamed(AppRouterConstants.names),
      ),
    ];
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Features',
        border: false,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: GridView.builder(
        padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: featureList.length,
        itemBuilder: (context, index) {
          final feature = featureList[index];
          return GestureDetector(
            onTap: feature.onTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.lightGreen.withValues(alpha: 0.2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (feature.image.isNotEmpty)
                    Image.asset(
                      feature.image,
                      fit: BoxFit.cover,
                      width: 50,
                      height: 50,
                    ),
                  vSpace4,
                  vSpace2,
                  Text(
                    feature.title,
                    maxLines: feature.title.length < 10 ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FeatureModel {
  final String title;
  final String image;
  final void Function()? onTap;

  _FeatureModel({
    required this.title,
    required this.image,
    required this.onTap,
  });
}
