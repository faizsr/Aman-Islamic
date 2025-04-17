import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/sign_in_page.dart';
import 'package:aman_mobile/src/features/store/presentation/controllers/order_controller.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/order/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrderListPage extends StatefulWidget {
  const OrderListPage({super.key});

  @override
  State<OrderListPage> createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage> {
  final authCtlr = Get.find<AuthController>();
  final orderCtlr = Get.find<OrderController>();

  @override
  void initState() {
    if (authCtlr.loggedInStatus.value) {
      orderCtlr.fetchAllOrders();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!authCtlr.loggedInStatus.value) {
        return const SignInPage();
      }
      final isLoading = orderCtlr.isLoading.value;
      return Scaffold(
        appBar: CustomAppbar(
          title: 'Your Orders',
          borderLight: true,
          bgColor: Theme.of(context).primaryColor,
          border: isLoading ? true : false,
        ),
        body: isLoading
            ? KCircularLoading()
            : orderCtlr.orders.isEmpty
                ? Center(child: Text('No orders found'))
                : ListView.separated(
                    itemCount: orderCtlr.orders.length,
                    separatorBuilder: (context, index) => vSpace20,
                    padding: EdgeInsets.only(bottom: 16),
                    itemBuilder: (context, index) {
                      bool isSameDate = true;
                      final order = orderCtlr.orders[index];
                      final now = DateTime.now();
                      final DateTime date = order.createdAt ?? now;
                      if (index == 0) {
                        isSameDate = false;
                      } else {
                        final DateTime prevDate =
                            orderCtlr.orders[index - 1].createdAt ?? now;
                        isSameDate = date.isAtSameMomentAs(prevDate);
                      }
                      if (index == 0 || !(isSameDate)) {
                        return Column(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color:
                                    AppColors.lightGreen.withValues(alpha: 0.1),
                              ),
                              child:
                                  Text(DateFormat('dd-MM-yyyy').format(date)),
                            ),
                            vSpace16,
                            OrderCard(order: order),
                          ],
                        );
                      } else {
                        return OrderCard(order: order);
                      }
                    },
                  ),
      );
    });
  }
}
