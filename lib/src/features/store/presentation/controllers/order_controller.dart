import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/order_model.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/cancel_order_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_orders_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_order_by_id_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/save_an_order_usecase.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  final SaveAnOrderUsecase saveAnOrderUsecase;
  final FetchAllOrdersUsecase fetchAllOrdersUsecase;
  final FetchOrderByIdUsecase fetchOrderByIdUsecase;
  final CancelOrderUsecase cancelOrderUsecase;

  OrderController({
    required this.saveAnOrderUsecase,
    required this.fetchAllOrdersUsecase,
    required this.fetchOrderByIdUsecase,
    required this.cancelOrderUsecase,
  });

  final cancelReasonCtlr = TextEditingController();
  final formKey = GlobalKey<FormState>();

  RxBool isLoading = RxBool(false);
  RxBool isBtnLoading = RxBool(false);
  RxBool isSingleLoading = RxBool(false);

  RxList<OrderModel> orders = <OrderModel>[].obs;
  Rx<OrderModel>? order = OrderModel().obs;

  void saveAnOrder(String addressId, String paymentMethod) async {
    isBtnLoading(true);
    final result = await saveAnOrderUsecase.call(addressId, paymentMethod);
    if (result == ResponseTypeStatus.success) {
      Get.toNamed(AppRouterConstants.orderSuccess);
    }
    isBtnLoading(false);
  }

  void fetchAllOrders() async {
    isLoading(true);
    final result = await fetchAllOrdersUsecase.call();
    if (result.isNotEmpty) orders(result);
    isLoading(false);
  }

  void fetchOrderById(String id) async {
    isSingleLoading(true);
    final result = await fetchOrderByIdUsecase.call(id);
    if (result != null) order!.value = result;
    isSingleLoading(false);
  }

  void cancelOrder(String id) async {
    isBtnLoading(true);
    final reason = cancelReasonCtlr.text;
    final result = await cancelOrderUsecase.call(id, reason);
    if (result != null) {
      order!.value = result;
      int index = orders.indexWhere(
        (e) => e.orderedItemId == result.orderedItemId,
      );
      orders[index] = result;
      orders.refresh();
    }
    Get.back();
    isBtnLoading(false);
  }
}
