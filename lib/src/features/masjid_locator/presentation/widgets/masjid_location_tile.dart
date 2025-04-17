import 'package:aman_mobile/src/core/helper/location_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/masjid_locator/data/models/mosque_model.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/controllers/masjid_locator_controller.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/widgets/masjid_detail_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class MasjidLocationTile extends StatelessWidget {
  const MasjidLocationTile({super.key, required this.mosque});

  final MosqueModel mosque;

  @override
  Widget build(BuildContext context) {
    final masjidCtlr = Get.find<MasjidLocatorController>();
    final distance = calculateDistance(mosque.latitude, mosque.longitude);

    return GestureDetector(
      onTap: () {
        masjidCtlr.fetchRoadDistance(mosque);
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          backgroundColor: Theme.of(context).primaryColor,
          builder: (context) {
            return MasjidDetailBottomSheet(mosque: mosque);
          },
        );
      },
      child: Container(
        color: AppColors.transparent,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mosque.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  vSpace2,
                  Text(
                    mosque.fullAddress,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .color!
                              .withValues(alpha: 0.6),
                        ),
                  ),
                ],
              ),
            ),
            hSpace16,
            Column(
              children: [
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.lightGreen.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Iconify(
                    AppIcons.directionUpRight,
                    color: AppColors.lightGreen,
                    size: 12,
                  ),
                ),
                vSpace8,
                Text(
                  '$distance km',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .color!
                          .withValues(alpha: 0.6)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
