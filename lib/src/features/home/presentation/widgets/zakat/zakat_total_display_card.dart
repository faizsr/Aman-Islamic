import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/zakat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ZakatTotalDisplayCard extends StatelessWidget {
  const ZakatTotalDisplayCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final zakatCtlr = Get.find<ZakatController>();

    return Obx(() {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.green,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            vSpace4,
            buildListTile(
              amount: '${zakatCtlr.totalAssets.value}',
              context: context,
              title: 'Total Assets',
              textClr: AppColors.white,
            ),
            vSpace12,
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: buildListTile(
                context: context,
                title: 'Zakat Due',
                amount: '${zakatCtlr.zakatDue.value}',
                textClr: AppColors.black,
              ),
            ),
            vSpace4,
          ],
        ),
      );
    });
  }

  Row buildListTile({
    required BuildContext context,
    required String title,
    required String amount,
    Color? textClr,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style:
              Theme.of(context).textTheme.titleMedium?.copyWith(color: textClr),
        ),
        Text(
          '$amount AED',
          style:
              Theme.of(context).textTheme.titleMedium?.copyWith(color: textClr),
        ),
      ],
    );
  }
}
