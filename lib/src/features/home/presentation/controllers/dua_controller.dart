import 'dart:developer';

import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_duas_usecase.dart';
import 'package:get/get.dart';

class DuaController extends GetxController {
  final FetchAllDuasUsecase fetchAllDuasUsecase;

  DuaController({required this.fetchAllDuasUsecase});

  RxList<DuaModel> duas = <DuaModel>[].obs;

  void fetchAllDuas(DuaType type) {
    final result = fetchAllDuasUsecase.call(type);
    log('Duas Length: ${result.length}');
    if (result.isNotEmpty) duas.value = result;
  }
}
