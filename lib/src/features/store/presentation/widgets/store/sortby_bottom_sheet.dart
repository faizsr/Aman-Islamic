import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_radio_list_tile.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SortbyBottomSheet extends StatelessWidget {
  const SortbyBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final productCtlr = Get.find<ProductController>();

    return Container(
      padding: EdgeInsets.fromLTRB(4, 8, 4, 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Obx(() {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                KIconButton(
                  icon: AppIcons.arrowLeft,
                  iconSize: 14,
                ),
                hSpace8,
                Text(
                  'Sort By',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            KRadioListTile(
              border: false,
              title: 'Latest',
              value: 'latest',
              groupValue: productCtlr.sortType.value,
              onChanged: _handleSortChange,
            ),
            KRadioListTile(
              border: false,
              title: 'Popular',
              value: 'popular',
              groupValue: productCtlr.sortType.value,
              onChanged: _handleSortChange,
            ),
            KRadioListTile(
              border: false,
              title: 'Low to high',
              value: 'low-to-high',
              groupValue: productCtlr.sortType.value,
              onChanged: _handleSortChange,
            ),
            KRadioListTile(
              border: false,
              title: 'High to low',
              value: 'high-to-low',
              groupValue: productCtlr.sortType.value,
              onChanged: _handleSortChange,
            ),
          ],
        );
      }),
    );
  }

  void _handleSortChange(String? value) {
    final productCtlr = Get.find<ProductController>();
    if (value != null) {
      productCtlr.changeSortType(value);
      productCtlr.fetchAllProducts();
      Get.back();
    }
  }
}
