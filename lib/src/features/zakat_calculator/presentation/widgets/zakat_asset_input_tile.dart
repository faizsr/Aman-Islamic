import 'package:aman_mobile/src/features/zakat_calculator/presentation/controllers/zakat_controller.dart';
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
            flex: 2,
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              onChanged: (value) => zakatCtlr.findZakatDue(),
              onTapOutside: (event) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                isDense: true,
                hintText: '0',
                contentPadding: EdgeInsets.fromLTRB(0, 4, 0, 4),
                suffixIcon: Text('AED'),
                suffixIconConstraints: BoxConstraints(),
              ),
            ),
          )
        ],
      ),
    );
  }
}
