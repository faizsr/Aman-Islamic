import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/zakat_calculator/presentation/controllers/zakat_controller.dart';
import 'package:aman_mobile/src/features/zakat_calculator/presentation/widgets/zakat_asset_input_tile.dart';
import 'package:aman_mobile/src/features/zakat_calculator/presentation/widgets/zakat_total_display_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ZakatCalculatorPage extends StatelessWidget {
  const ZakatCalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final zakatCtlr = Get.find<ZakatController>();

    return Scaffold(
      appBar: CustomAppbar(
        title: 'Zakat Calculator',
        borderLight: true,
        bgColor: AppColors.white,
      ),
      body: Column(
        spacing: 4,
        children: [
          ZakatAssetInputTile(
            title: 'Cash in hand',
            controller: zakatCtlr.cashCtlr,
          ),
          ZakatAssetInputTile(
            title: 'Gold',
            controller: zakatCtlr.goldCtlr,
          ),
          ZakatAssetInputTile(
            title: 'Silver',
            controller: zakatCtlr.silverCtlr,
          ),
          ZakatAssetInputTile(
            title: 'Investments',
            controller: zakatCtlr.investmentsCtlr,
          ),
          ZakatAssetInputTile(
            title: 'Business',
            controller: zakatCtlr.businessCtlr,
          ),
        ],
      ),
      bottomSheet: ZakatTotalDisplayCard(),
    );
  }
}
