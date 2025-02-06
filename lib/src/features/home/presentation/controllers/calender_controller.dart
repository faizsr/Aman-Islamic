import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/fetch_calender_by_year_usecase.dart';
import 'package:get/get.dart';

class CalenderController extends GetxController {
  final FetchCalenderByYearUsecase fetchCalenderByYearUsecase;

  CalenderController({required this.fetchCalenderByYearUsecase});

  RxList<CalenderModel> calenders = <CalenderModel>[].obs;

  @override
  void onInit() {
    // fetchByYear();
    super.onInit();
  }

  Future<void> fetchByYear() async {
    calenders.value = await fetchCalenderByYearUsecase.call();
  }
}
