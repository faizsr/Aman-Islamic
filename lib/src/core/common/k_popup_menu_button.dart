import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KPopupMenuButton extends StatelessWidget {
  const KPopupMenuButton({
    super.key,
    required this.choices,
    this.onSelected,
  });

  final List<String> choices;
  final void Function(String)? onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      elevation: 0,
      position: PopupMenuPosition.under,
      popUpAnimationStyle: AnimationStyle(
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut,
        duration: const Duration(milliseconds: 400),
        reverseDuration: const Duration(milliseconds: 400),
      ),
      menuPadding: const EdgeInsets.all(2),
      color: AppColors.green,
      iconColor: AppColors.white,
      offset: const Offset(-16, -2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      onSelected: onSelected,
      itemBuilder: (BuildContext context) {
        return choices.map((String choice) {
          return PopupMenuItem<String>(
            height: 36,
            value: choice,
            child: Row(
              children: [
                Iconify(
                  AppIcons.logout,
                  size: 16,
                  color: AppColors.white,
                ),
                hSpace8,
                Text(
                  choice,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontFamily: sfPro, color: AppColors.white),
                ),
              ],
            ),
          );
        }).toList();
      },
    );
  }
}
