import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/di/dependency_injection.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/dua_controller.dart';
import 'package:aman_mobile/src/features/home/presentation/widgets/dua/dua_view_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DuaViewPage extends StatefulWidget {
  const DuaViewPage({super.key});

  @override
  State<DuaViewPage> createState() => _DuaViewPageState();
}

class _DuaViewPageState extends State<DuaViewPage> {
  final duaCtlr = Get.put(DuaController(fetchAllDuasUsecase: sl()));
  final type = Get.arguments['type'] as DuaType;
  final title = Get.arguments['title'] as String;

  @override
  void initState() {
    duaCtlr.fetchAllDuas(type);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: title,
        border: false,
        bgColor: AppColors.white,
        centerTitle: true,
      ),
      body: Obx(() {
        return ListView.separated(
          itemCount: duaCtlr.duas.length,
          padding: const EdgeInsets.all(14),
          separatorBuilder: (context, index) => vSpace32,
          itemBuilder: (context, index) {
            final dua = duaCtlr.duas[index];
            return DuaViewTile(dua: dua, index: index);
          },
        );
      }),
    );
  }
}
