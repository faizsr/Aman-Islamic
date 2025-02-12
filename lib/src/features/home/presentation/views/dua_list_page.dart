import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/dua/dua_list_tile.dart';
import 'package:flutter/material.dart';

class DuaListPage extends StatelessWidget {
  const DuaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Duas & Dhikrs',
        bgColor: AppColors.white,
        border: false,
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 16 / 4,
        ),
        itemCount: 5,
        itemBuilder: (context, index) {
          return DuaListTile(index: index);
        },
      ),
    );
  }
}
