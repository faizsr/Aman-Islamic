import 'dart:ui';

import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/data/models/names_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/names_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NamesOfAllahListPage extends StatefulWidget {
  const NamesOfAllahListPage({super.key});

  @override
  State<NamesOfAllahListPage> createState() => _NamesOfAllahListPageState();
}

class _NamesOfAllahListPageState extends State<NamesOfAllahListPage> {
  final nameCtlr =
      Get.put(NamesController(fetchAll99NamesOfAllahUsecase: sl()));

  @override
  void initState() {
    nameCtlr.fetchAllNames();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        border: false,
        centerTitle: true,
        title: '99 Names Of Allah',
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Obx(() {
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          itemCount: nameCtlr.namesOfAllah.length,
          separatorBuilder: (context, index) => vSpace16,
          itemBuilder: (context, index) {
            final name = nameCtlr.namesOfAllah[index];
            return buildCard(name, context);
          },
        );
      }),
    );
  }

  Stack buildCard(NamesModel name, BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: -150,
          right: 0,
          top: -120,
          bottom: 50,
          child: Transform.rotate(
            angle: -0.4,
            child: Image.asset(AppAssets.artBoard2),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.teal.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Container(
                    width: 28,
                    padding: const EdgeInsets.all(4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.teal.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(name.number.toString()),
                  ),
                ),
              ),
              vSpace12,
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  name.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              vSpace12,
              Text(
                name.transliteration,
                style: AppTextstyles.subTitleLg.copyWith(
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
              Text(
                name.meaning,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.lightGreen),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
