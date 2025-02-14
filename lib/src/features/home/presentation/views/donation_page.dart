import 'dart:ui';

import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class DonationPage extends StatelessWidget {
  const DonationPage({super.key});

  @override
  Widget build(BuildContext context) {
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getHeight(context);
    return Scaffold(
      body: Stack(
        children: [
          buildBackground(),
          buildBgMosque(h),
          SafeArea(
            child: Column(
              children: [
                buildAppbar(),
                vSpace40,
                vSpace20,
                buildMessageCard(context),
                vSpace40,
                vSpace40,
                vSpace20,
                buildAccountDetailsCard(w, context)
              ],
            ),
          )
        ],
      ),
    );
  }

  Padding buildAccountDetailsCard(double w, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            width: w,
            decoration: BoxDecoration(
              color: AppColors.green.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Donation Account Details:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                vSpace8,
                Text(
                  'Name: 369 Charity',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                vSpace2,
                Text(
                  'Account No: 188930XXXXXX2332',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                vSpace2,
                Text(
                  'IFSC: 23880320',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container buildMessageCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.teal),
      ),
      child: Column(
        children: [
          vSpace4,
          const Text(
            "ظِلُّ الْمُؤْمِنِ يَوْمَ الْقِيَامَةِ صَدَقَتُهُ. مُحَمَّدﷺ",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          vSpace2,
          Text(
            "The believer’s shade on the Day of Resurrection will be his charity (P.S)",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          vSpace4,
        ],
      ),
    );
  }

  SizedBox buildAppbar() {
    return SizedBox(
      height: kToolbarHeight,
      child: CustomAppbar(
        title: 'Donate',
        bgColor: AppColors.transparent,
      ),
    );
  }

  Positioned buildBackground() {
    return Positioned(
      top: 30,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: 0.3,
        child: Transform.scale(
          scale: 2.2,
          child: Image.asset(AppAssets.artBoard2),
        ),
      ),
    );
  }

  Positioned buildBgMosque(double h) {
    return Positioned(
      height: h / 0.9,
      left: 0,
      right: -8,
      child: Opacity(
        opacity: 0.6,
        child: Transform.scale(
          scale: 1.8,
          child: Image.asset(AppAssets.mosque2),
        ),
      ),
    );
  }
}
