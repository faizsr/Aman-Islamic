import 'package:aman_mobile/src/core/common/k_radio_list_tile.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class PaymentMethodCard extends StatelessWidget {
  const PaymentMethodCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PAYMENT METHOD',
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(fontFamily: sfPro),
        ),
        vSpace8,
        KRadioListTile(
          title: 'Cash on Delivery',
          groupValue: 'cod',
          value: 'cod',
          border: true,
          onChanged: (val) {},
        ),
      ],
    );
  }
}
