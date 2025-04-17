import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_radio_list_tile.dart';
import 'package:aman_mobile/src/features/profile/presentation/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeSwitchPage extends StatelessWidget {
  const ThemeSwitchPage({
    super.key,
  });

  final List<ThemeMode> _themes = const [
    ThemeMode.dark,
    ThemeMode.light,
    ThemeMode.system
  ];
  final List<String> _themesNames = const ['Dark', 'Light', 'System'];

  final selectedTheme = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    final userCtlr = Get.find<UserController>();

    return Scaffold(
      appBar: CustomAppbar(
        title: 'Theme',
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            children: List.generate(
              _themes.length,
              (index) {
                final String label = _themesNames[index];
                final ThemeMode theme = _themes[index];
                return KRadioListTile<ThemeMode>(
                  title: label,
                  value: theme,
                  groupValue: userCtlr.selectedTheme.value,
                  onChanged: (val) => userCtlr.selectTheme(val!),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
