import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/helper/location_helper.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/controllers/masjid_locator_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/widgets/masjid_location_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MasjidDetailBottomSheet extends StatelessWidget {
  const MasjidDetailBottomSheet({
    super.key,
    required this.mosque,
  });

  final MosqueModel mosque;

  @override
  Widget build(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    final masjidCtlr = Get.find<MasjidLocatorController>();
    final distance = calculateDistance(mosque.latitude, mosque.longitude);

    return Container(
      width: w,
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MasjidLocationTile(mosque: mosque),
          vSpace16,
          Row(
            children: [
              buildDistanceCard(
                context: context,
                title: 'Aerial Distance',
                distance: '$distance km',
              ),
              hSpace16,
              Obx(() {
                return buildDistanceCard(
                  context: context,
                  title: 'Road Distance',
                  distance: '${masjidCtlr.roadDistance.value} km',
                );
              })
            ],
          ),
          vSpace16,
          SizedBox(
            width: w,
            height: 55,
            child: KTextButton(
              iconSize: 18,
              icon: AppIcons.location,
              bgColor: AppColors.green,
              label: 'Start Navigation',
              onPressed: () {
                masjidCtlr.openGoogleMaps(mosque);
              },
            ),
          )
        ],
      ),
    );
  }

  Expanded buildDistanceCard({
    required BuildContext context,
    required String title,
    required String distance,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.teal.withValues(alpha: 0.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            vSpace2,
            Text(
              distance,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .color!
                      .withValues(alpha: 0.6)),
            ),
          ],
        ),
      ),
    );
  }
}
