import 'package:aman_mobile/src/features/home/data/models/names_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_all_99_names_of_allah_usecase.dart';
import 'package:get/get.dart';

class NamesController extends GetxController {
  final FetchAll99NamesOfAllahUsecase fetchAll99NamesOfAllahUsecase;

  NamesController({required this.fetchAll99NamesOfAllahUsecase});

  RxList<NamesModel> namesOfAllah = <NamesModel>[].obs;

  void fetchAllNames() {
    final result = fetchAll99NamesOfAllahUsecase.call();
    if (result.isNotEmpty) namesOfAllah.value = result;
  }
}
