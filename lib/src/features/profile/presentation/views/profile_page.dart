import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/action_tile_widget.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/profile_action_card.dart';
import 'package:aman_mobile/src/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.white),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const ProfileHeaderCard(),
            vSpace16,
            const ProfileActionCard(),
            vSpace16,
            ActionTileWidget(
              leading: AppIcons.settings,
              title: 'Settings',
              hPadding: 16,
              vPadding: 12,
              enableBg: true,
            ),
            vSpace16,
            ActionTileWidget(
              leading: AppIcons.settings,
              title: 'Logout',
              hPadding: 16,
              vPadding: 12,
              enableBg: true,
              onTap: () {
                final authCtlr = Get.find<AuthController>();
                authCtlr.logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}
