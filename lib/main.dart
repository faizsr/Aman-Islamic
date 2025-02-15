import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/router/app_router_config.dart';
import 'package:aman_mobile/src/core/services/background_services.dart';
import 'package:aman_mobile/src/core/services/notification_services.dart';
import 'package:aman_mobile/src/core/styles/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjections(); // Initialize Dependencies
  await NotificationServices().init(); // Initialize Notification
  initWorkManager(); // Initialize Background Worker
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aman App',
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      home: const BottomNavPage(),
      getPages: AppRouterConfig.routes,
    );
  }
}
