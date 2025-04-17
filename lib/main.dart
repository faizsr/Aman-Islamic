import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/router/app_router_config.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/core/styles/app_theme.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'src/core/router/app_router_constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // Initialize Hive DB
  await initInjections(); // Initialize Dependencies
  await NotiServices().init(); // Initialize Notification
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final userCtlr = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Aman App',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: userCtlr.selectedTheme.value,
        initialRoute: AppRouterConstants.splash,
        getPages: AppRouterConfig.routes,
      );
    });
  }
}
