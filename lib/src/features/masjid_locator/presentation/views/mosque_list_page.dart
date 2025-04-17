import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/home_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/controllers/masjid_locator_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/widgets/masjid_location_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MosquesListPage extends StatefulWidget {
  const MosquesListPage({super.key});

  @override
  State<MosquesListPage> createState() => _MosquesListPageState();
}

class _MosquesListPageState extends State<MosquesListPage> {
  final masjidLocatorCtlr = Get.find<MasjidLocatorController>();
  final homeCtlr = Get.find<HomeController>();

  @override
  void initState() {
    final location = homeCtlr.location.value;
    if (location != null) {
      masjidLocatorCtlr.fetchAllMosques(location.longitude, location.latitude);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Near by Mosques',
        borderLight: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Obx(
        () {
          if (masjidLocatorCtlr.isLoading.value) {
            return KCircularLoading();
          }
          if (masjidLocatorCtlr.mosques.isEmpty) {
            return Center(
              child: Text('No nearby mosques found'),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: masjidLocatorCtlr.mosques.length,
            separatorBuilder: (context, index) => Column(
              children: [vSpace12, vSpace12],
            ),
            itemBuilder: (context, index) {
              final mosque = masjidLocatorCtlr.mosques[index];
              return MasjidLocationTile(mosque: mosque);
            },
          );
        },
      ),
    );
  }
}
