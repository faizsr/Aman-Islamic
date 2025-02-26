import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class RewardHistoryPage extends StatelessWidget {
  const RewardHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Reward History',
        centerTitle: true,
        borderLight: true,
        bgColor: AppColors.white,
      ),
      body: ListView.separated(
        itemCount: 10,
        separatorBuilder: (context, index) => separator3,
        padding: EdgeInsets.only(bottom: 16),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Performing prayers on time',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontFamily: sfPro),
                    ),
                    vSpace4,
                    Text(
                      '26-03-2005   12:54 PM',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.black.withValues(alpha: 0.6)),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: Image.asset(AppAssets.pointCoin),
                    ),
                    hSpace4,
                    Text(
                      '+5',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
