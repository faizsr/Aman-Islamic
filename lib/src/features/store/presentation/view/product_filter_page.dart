import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store/filter_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductFilterPage extends StatelessWidget {
  const ProductFilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final productCtlr = Get.find<ProductController>();

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      appBar: CustomAppbar(
        title: 'Filter',
        centerTitle: true,
        borderLight: true,
        bgColor: Theme.of(context).primaryColor,
        actions: [
          KTextButton(
            label: 'Reset All',
            iconColor: Theme.of(context).textTheme.labelLarge!.color,
            onPressed: () => productCtlr.clearFilters(),
          ),
          hSpace8,
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildFilterSection(),
        ],
      ),
      floatingActionButton: buildApplyButton(context),
    );
  }

  Expanded buildFilterSection() {
    return const Expanded(
      child: Padding(
        padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              flex: 1,
              child: FilterByItemsList(),
            ),
            Expanded(
              flex: 2,
              child: FilterItemValuesList(),
            ),
          ],
        ),
      ),
    );
  }

  Container buildApplyButton(BuildContext context) {
    final productCtlr = Get.find<ProductController>();
    return Container(
      height: 45,
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: KTextButton(
        label: 'Apply',
        bgColor: AppColors.green,
        onPressed: () {
          productCtlr.fetchAllProducts();
          Get.back();
        },
      ),
    );
  }
}
