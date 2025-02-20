import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ZakatController extends GetxController {
  final cashCtlr = TextEditingController();
  final goldCtlr = TextEditingController();
  final silverCtlr = TextEditingController();
  final investmentsCtlr = TextEditingController();
  final businessCtlr = TextEditingController();

  RxNum totalAssets = RxNum(0);
  RxNum zakatDue = RxNum(0);

  void findZakatDue() {
    num cash = num.tryParse(cashCtlr.text) ?? 0;
    num gold = num.tryParse(goldCtlr.text) ?? 0;
    num silver = num.tryParse(silverCtlr.text) ?? 0;
    num investments = num.tryParse(investmentsCtlr.text) ?? 0;
    num business = num.tryParse(businessCtlr.text) ?? 0;

    totalAssets.value = cash + gold + silver + investments + business;
    zakatDue.value = totalAssets.value * (2.5 / 100);
    log('Total Assets: $totalAssets');
    log('Zakat Due: $zakatDue');
  }
}
