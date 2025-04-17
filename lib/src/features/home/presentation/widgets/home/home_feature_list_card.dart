import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HomeFeatureListCard extends StatefulWidget {
  const HomeFeatureListCard({
    super.key,
  });

  @override
  State<HomeFeatureListCard> createState() => _HomeFeatureListCardState();
}

class _HomeFeatureListCardState extends State<HomeFeatureListCard> {
  // double height = 90;
  double height = 185;
  bool showMore = true;
  bool showAnimation = true;
  int currentPage = 0;

  // void enableAnimation() async {
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   showAnimation = true;
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: height,
      curve: Curves.ease,
      width: double.infinity,
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
      decoration: BoxDecoration(
        // color: AppColors.darkGreen,
        gradient: LinearGradient(
          colors: [
            AppColors.lightGreen,
            AppColors.green.withValues(alpha: 0.8),
            AppColors.darkGreen.withValues(alpha: 0.9),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      // onEnd: () async {
      //   showMore = height == 185 ? true : false;
      //   setState(() {});
      //   enableAnimation();
      // },
      child: Column(
        children: [
          Expanded(
            child: PageView(
              onPageChanged: (value) {
                currentPage = value;
                setState(() {});
              },
              children: [
                Column(
                  children: [
                    vSpace16,
                    firstFeatureRow(context),
                    // if (showMore) ...[
                    vSpace20,
                    secondFeatureRow(context),
                    // ]
                  ],
                ),
                // if (height == 185) thirdFeatureRow(context),
                thirdFeatureRow(context),
              ],
            ),
          ),
          // if (showMore) ...[
          buildPageIndicator(),
          vSpace12,
          // ]
        ],
      ),
    );
  }

  Padding thirdFeatureRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // buildFeatureTile(
          //   title: 'Masjid',
          //   context: context,
          //   image: AppAssets.masjid,
          //   onTap: () => Get.toNamed(AppRouterConstants.masjidLocator),
          // ),
          buildFeatureTile(
            title: 'Donation',
            context: context,
            image: AppAssets.donation,
            onTap: () => Get.toNamed(AppRouterConstants.donation),
          ),
          buildFeatureTile(
            title: '99 Names',
            context: context,
            image: AppAssets.nintyNinenNames,
            onTap: () => Get.toNamed(AppRouterConstants.names),
          ),
          Spacer(),
          Spacer(),
          Spacer(),
        ],
      ),
    );
  }

  AnimatedOpacity secondFeatureRow(BuildContext context) {
    return AnimatedOpacity(
      opacity: showAnimation ? 1 : 0,
      duration: const Duration(milliseconds: 200),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buildFeatureTile(
            title: 'Calendar',
            context: context,
            image: AppAssets.calendar,
            onTap: () => Get.toNamed(AppRouterConstants.calendar),
          ),
          buildFeatureTile(
            title: 'Zakat',
            context: context,
            image: AppAssets.zakat,
            onTap: () => Get.toNamed(AppRouterConstants.zakatCalculator),
          ),
          buildFeatureTile(
            title: 'Fasting',
            context: context,
            image: AppAssets.fasting,
            onTap: () => Get.toNamed(AppRouterConstants.fasting),
          ),
          buildFeatureTile(
            title: 'Tasbih',
            context: context,
            image: AppAssets.tasbih,
            onTap: () => Get.toNamed(AppRouterConstants.tasbih),
          ),
          // buildFeatureTile(
          //   title: 'Store',
          //   context: context,
          //   image: AppAssets.store,
          //   onTap: () => Get.toNamed(AppRouterConstants.store),
          // ),
          buildFeatureTile(
            title: 'Masjid',
            context: context,
            image: AppAssets.masjid,
            onTap: () => Get.toNamed(AppRouterConstants.masjidLocator),
          ),
        ],
      ),
    );
  }

  Row firstFeatureRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        buildFeatureTile(
          title: 'Quran',
          context: context,
          image: AppAssets.quran,
          onTap: () => indexChangeNotifier.value = 2,
        ),
        buildFeatureTile(
          title: 'Duas',
          context: context,
          image: AppAssets.duas,
          onTap: () => Get.toNamed(AppRouterConstants.duas),
        ),
        buildFeatureTile(
          title: 'Qibla',
          context: context,
          image: AppAssets.qibla,
          onTap: () => Get.toNamed(AppRouterConstants.qibla),
        ),
        buildFeatureTile(
          title: 'Hadith',
          context: context,
          image: AppAssets.hadith,
          onTap: () => Get.toNamed(AppRouterConstants.hadithBooks),
        ),
        // buildFeatureTile(
        //   title: showMore ? 'Less' : 'More',
        //   context: context,
        //   svg: showMore ? AppIcons.less : AppIcons.more,
        //   onTap: () {
        //     showMore = false;
        //     showAnimation = false;
        //     height == 185 ? height = 90 : height = 90 + 95;
        //     setState(() {});
        //   },
        // ),
        buildFeatureTile(
          title: 'Store',
          context: context,
          image: AppAssets.store,
          onTap: () => Get.toNamed(AppRouterConstants.store),
        ),
      ],
    );
  }

  Widget buildFeatureTile({
    required BuildContext context,
    String image = '',
    String svg = '',
    required String title,
    void Function()? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image.isNotEmpty)
              Image.asset(
                image,
                fit: BoxFit.cover,
                width: 38,
                height: 38,
              ),
            if (svg.isNotEmpty)
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                child: Iconify(svg, size: 30),
              ),
            vSpace4,
            vSpace2,
            Text(
              title,
              maxLines: 1,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: AppColors.white),
            )
          ],
        ),
      ),
    );
  }

  Row buildPageIndicator() {
    return Row(
      spacing: 4,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        2,
        (index) {
          return AnimatedContainer(
            height: 2,
            width: 15,
            curve: Curves.easeInOut,
            duration: const Duration(microseconds: 400),
            color: currentPage == index
                ? AppColors.white
                : AppColors.white.withValues(alpha: 0.5),
          );
        },
      ),
    );
  }
}
