import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ZakatController extends GetxController {
  final cashCtlr = TextEditingController();
  final bankCltr = TextEditingController();
  final cryptoCtlr = TextEditingController();
  final stockCtlr = TextEditingController();
  final goldCtlr = TextEditingController();
  final silverCtlr = TextEditingController();
  final treasureCtlr = TextEditingController();
  final agricultureCtlr = TextEditingController();
  final liveStockCtlr = TextEditingController();
  final liabilityCtlr = TextEditingController();
  final goldMarketPriceCtlr = TextEditingController();
  final silverMarketPriceCtlr = TextEditingController();

  RxNum totalAssets = RxNum(0);
  RxNum zakatDue = RxNum(0);

  void findZakatDue() {
    num cash = num.tryParse(cashCtlr.text) ?? 0;
    num bank = num.tryParse(bankCltr.text) ?? 0;
    num gold = num.tryParse(goldCtlr.text) ?? 0;
    num silver = num.tryParse(silverCtlr.text) ?? 0;
    num crypto = num.tryParse(cryptoCtlr.text) ?? 0;
    num stock = num.tryParse(stockCtlr.text) ?? 0;
    num treasure = num.tryParse(treasureCtlr.text) ?? 0;
    num agriculture = num.tryParse(agricultureCtlr.text) ?? 0;
    num liveStock = num.tryParse(liveStockCtlr.text) ?? 0;
    num liabilities = num.tryParse(liabilityCtlr.text) ?? 0;
    num goldMarketPrice = num.tryParse(goldMarketPriceCtlr.text) ?? 0;
    num silverMarketPrice = num.tryParse(silverMarketPriceCtlr.text) ?? 0;

    // totalAssets.value = cash + gold + silver + investments + business;
    // zakatDue.value = totalAssets.value * (2.5 / 100);

    final nisabInGold = 85 * goldMarketPrice;
    final nisabinSilver = 595 * silverMarketPrice;
    final nisab = gold > 0 ? nisabInGold : nisabinSilver;
    log('Nisab: $nisab');
    totalAssets.value = cash + bank + crypto + stock + silver + gold;
    final zakatAmount = totalAssets - liabilities;

    if (zakatAmount >= nisab) {
      num zakat = 0;

      // 20% Zakat on Treasure Value-
      zakat += treasure * 0.20;

      // 2.5% on sumofAsset(zakatableamount)
      zakat += zakatAmount * 0.025;

      // 5% on Agricultiral cultivation
      zakat += agriculture * 0.05;

      // 2.5% on LiveStockAsset in cuLtivation
      zakat += liveStock * 0.025;

      zakatDue.value = zakat;
    } else {
      zakatDue.value = 0;
    }

    log('Total Assets: $totalAssets');
    log('Zakat Due: $zakatDue');
  }
}
