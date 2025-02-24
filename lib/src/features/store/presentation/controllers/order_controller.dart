import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/save_an_order_usecase.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  final SaveAnOrderUsecase saveAnOrderUsecase;

  OrderController({required this.saveAnOrderUsecase});

  RxBool isBtnLoading = RxBool(false);

  void saveAnOrder(String addressId, String paymentMethod) async {
    isBtnLoading(true);
    final result = await saveAnOrderUsecase.call(addressId, paymentMethod);
    if (result == ResponseTypeStatus.success) {
      Get.toNamed(AppRouterConstants.orderSuccess);
    }
    isBtnLoading(false);
  }
}
