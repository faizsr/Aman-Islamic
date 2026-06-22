import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/zakat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ZakatAssetInputTile extends StatelessWidget {
  const ZakatAssetInputTile({
    super.key,
    required this.title,
    this.amount = '',
    this.controller,
  });

  final String title;
  final String amount;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final zakatCtlr = Get.find<ZakatController>();

    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            flex: 3,
            child: Text(title, style: Theme.of(context).textTheme.titleMedium),
          ),
          Expanded(
            flex: 2,
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              onChanged: (value) => zakatCtlr.findZakatDue(),
              onTapOutside: (event) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                isDense: true,
                hintText: '0',
                contentPadding: EdgeInsets.fromLTRB(8, 4, 4, 4),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('AED'),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.green.withValues(alpha: 0.2),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.green.withValues(alpha: 0.2),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.green.withValues(alpha: 0.2),
                  ),
                ),
                suffixIconConstraints: BoxConstraints(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
