import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/tasbih_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TasbihSettingBottomSheet extends StatefulWidget {
  const TasbihSettingBottomSheet({super.key});

  @override
  State<TasbihSettingBottomSheet> createState() =>
      _TasbihSettingBottomSheetState();
}

class _TasbihSettingBottomSheetState extends State<TasbihSettingBottomSheet> {
  final tasbihCtlr = Get.find<TasbihController>();
  final textCtlr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildTopBar(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                buildCountValueCard(context: context, value: '33'),
                buildCountValueCard(context: context, value: '100'),
                buildCountValueCard(context: context, value: '150'),
                buildCountValueCard(context: context, value: 'custom'),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildCountValueCard({
    required BuildContext context,
    String value = '',
  }) {
    double h = ResponsiveHelper.getHeight(context);
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      return GestureDetector(
        onTap: () => tasbihCtlr.changeTempLimit(value),
        child: Container(
          width: (w * 0.5) - 18,
          height: h * 0.08,
          decoration: BoxDecoration(
            border: Border.all(
              color: tasbihCtlr.tempLimit.value == value
                  ? AppColors.lightGreen
                  : AppColors.black.withValues(alpha: 0.2),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: value != 'custom'
              ? Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge,
                )
              : buildCustomInputField(context, value),
        ),
      );
    });
  }

  TextFormField buildCustomInputField(BuildContext context, String value) {
    return TextFormField(
      controller: textCtlr,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      onTap: () => tasbihCtlr.changeTempLimit(value),
      style: Theme.of(context).textTheme.titleLarge,
      decoration: InputDecoration(
        hintText: 'Custom',
        hintStyle: Theme.of(context).textTheme.bodyMedium,
        border: InputBorder.none,
      ),
    );
  }

  Widget buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          KIconButton(
            icon: AppIcons.close,
            iconSize: 30,
            color: Theme.of(context).appBarTheme.foregroundColor,
            onPressed: () => Get.back(),
          ),
          hSpace4,
          Text(
            'Adjust the count limit',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const Spacer(),
          KTextButton(
            label: 'Done',
            iconColor: Theme.of(context).appBarTheme.foregroundColor,
            borderColor: Theme.of(context).colorScheme.outline,
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
            onPressed: () {
              tasbihCtlr.changeLimit(customLimit: textCtlr.text);
              Get.back();
            },
          )
        ],
      ),
    );
  }
}
