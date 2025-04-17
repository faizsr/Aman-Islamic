import 'package:aman_mobile/src/core/common/k_check_box.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/category_model.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

ValueNotifier filterSelectedIndex = ValueNotifier<int>(0);

class FilterByItemsList extends StatelessWidget {
  const FilterByItemsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['Category', 'Subcategory'];

    return Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      child: Scrollbar(
        child: ListView.separated(
          itemCount: filters.length,
          separatorBuilder: (context, index) => vSpace8,
          itemBuilder: (context, index) {
            String filter = filters[index];
            return buildItemBtn(context, filter, index);
          },
        ),
      ),
    );
  }

  Widget buildItemBtn(BuildContext context, String filter, int index) {
    return ValueListenableBuilder(
      valueListenable: filterSelectedIndex,
      builder: (context, selectedIndex, child) {
        return GestureDetector(
          onTap: () => filterSelectedIndex.value = index,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
            decoration: BoxDecoration(
              color: index == selectedIndex
                  ? Theme.of(context).colorScheme.secondary
                  : null,
            ),
            child: Text(
              filter,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(),
            ),
          ),
        );
      },
    );
  }
}

class FilterItemValuesList extends StatelessWidget {
  const FilterItemValuesList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final productCtlr = Get.find<ProductController>();

    return ValueListenableBuilder(
      valueListenable: filterSelectedIndex,
      builder: (context, selectedIndex, child) {
        return Obx(() {
          var values = [];
          if (selectedIndex == 0) {
            values = productCtlr.categories;
          } else if (selectedIndex == 1) {
            values = productCtlr.subCategories;
          }
          return ListView.separated(
            itemCount: values.length,
            separatorBuilder: (context, index) => vSpace2,
            itemBuilder: (context, index) {
              return buildTile(values[index], selectedIndex, context);
            },
          );
        });
      },
    );
  }

  Widget buildTile(dynamic value, int index, BuildContext context) {
    final productCtlr = Get.find<ProductController>();
    bool isCheck = false;
    String text = '';

    return Obx(() {
      if (value is CategoryModel) {
        text = value.name;
        isCheck = productCtlr.selectedCategories.contains(value.id);
      } else if (value is SubcategoryModel) {
        isCheck = productCtlr.selectedSubcategories.contains(value.id);
        text = value.name;
      }
      return GestureDetector(
        onTap: () {
          if (value is CategoryModel) {
            productCtlr.filterProducts(categoryId: value.id);
          } else if (value is SubcategoryModel) {
            productCtlr.filterProducts(subcategoryId: value.id);
          }
        },
        child: Container(
          color: AppColors.transparent,
          padding: const EdgeInsets.fromLTRB(12, 5, 6, 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text),
              KCheckBox(
                check: isCheck,
                iconColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: Theme.of(context).colorScheme.secondary,
              ),
            ],
          ),
        ),
      );
    });
  }
}
