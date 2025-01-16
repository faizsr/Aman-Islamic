import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/styles/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aman App',
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      home: const BottomNavPage(),
    );
  }
}
