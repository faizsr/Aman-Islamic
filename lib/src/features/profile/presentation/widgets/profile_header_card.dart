import 'package:aman_mobile/src/core/common/k_rich_text.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final authCtlr = Get.find<AuthController>();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.green, AppColors.lightGreen],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            top: -20,
            left: 150,
            right: -150,
            child: Transform.scale(
              scale: 1.2,
              child: Opacity(
                opacity: 0.4,
                child: Image.asset(
                  AppAssets.artBoard,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Obx(() {
            bool isLoggedIn = authCtlr.loggedInStatus.value;
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      image: isLoggedIn
                          ? DecorationImage(
                              image: AssetImage(AppAssets.profile),
                            )
                          : null,
                    ),
                    child:
                        !isLoggedIn ? Iconify(AppIcons.userPlaceholder) : null,
                  ),
                  hSpace12,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KRichText(
                        text1: 'Salaam, ',
                        text2: isLoggedIn ? 'Malik' : 'tap to Log in',
                        disableUnderline: true,
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: AppColors.white),
                        onTap: () {
                          Get.toNamed(AppRouterConstants.signInEmail);
                        },
                      ),
                      vSpace2,
                      Text(
                        isLoggedIn
                            ? 'Member since 12 Nov 2024'
                            : 'Register for a personalised experience',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontFamily: sfPro,
                            color: AppColors.white.withValues(alpha: 0.6)),
                      )
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            );
          }),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () {},
              icon: Iconify(AppIcons.more2),
            ),
          )
        ],
      ),
    );
  }
}
