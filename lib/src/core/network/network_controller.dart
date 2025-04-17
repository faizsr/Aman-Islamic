import 'dart:developer';

import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:aman_mobile/src/core/common/custom_snackbar.dart';

class NetworkController extends GetxController {
  RxList<ConnectivityResult> connectivityResult = [ConnectivityResult.none].obs;
  RxBool isConnected = RxBool(true);

  @override
  void onInit() async {
    super.onInit();
    await checkInitialConnectivity();
    Connectivity().onConnectivityChanged.listen(_initConnectivity);
  }

  void _initConnectivity(List<ConnectivityResult> result) async {
    connectivityResult.value = result;
    if (result.contains(ConnectivityResult.none)) {
      isConnected.value = false;
      log('No Internet Connection');
      SchedulerBinding.instance.addPostFrameCallback((_) {
        showCustomSnackbar(
          type: SnackType.failure,
          content: 'Check your internet connection',
          dismissDirection: DismissDirection.none,
          duration: Duration(days: 1),
        );
      });
    } else {
      isConnected.value = true;
      log('Back to Internet Connection');
      SchedulerBinding.instance.addPostFrameCallback((_) {
        final context = Get.context!;
        if (context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        }
      });
    }
  }

  Future<void> checkInitialConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      isConnected.value = false;
      log('Not connected');
    } else {
      log('Connected');
      isConnected.value = true;
    }
  }
}
