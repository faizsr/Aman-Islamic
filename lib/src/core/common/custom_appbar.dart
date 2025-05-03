import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subTitle;
  final List<Widget> actions;
  final Color? bgColor;
  final bool centerTitle;
  final bool border;
  final bool borderLight;
  final bool titleWhite;

  const CustomAppbar({
    super.key,
    required this.title,
    this.subTitle = '',
    this.actions = const [],
    this.bgColor,
    this.centerTitle = false,
    this.border = true,
    this.borderLight = false,
    this.titleWhite = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: bgColor ?? AppColors.lightGreen,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Iconify(
          AppIcons.arrowLeft,
          size: 14,
          color: titleWhite
              ? AppColors.white
              : Theme.of(context).appBarTheme.foregroundColor,
        ),
      ),
      centerTitle: centerTitle,
      titleSpacing: 4,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 1,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: titleWhite
                    ? AppColors.white
                    : Theme.of(context).appBarTheme.foregroundColor),
          ),
          if (subTitle.isNotEmpty)
            Text(
              subTitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: titleWhite
                      ? AppColors.white.withValues(alpha: 0.8)
                      : Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .color!
                          .withValues(alpha: 0.7),
                  fontFamily: lexendDeca),
            )
        ],
      ),
      actions: actions,
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: border
              ? Divider(
                  height: 0,
                  color: Theme.of(context).colorScheme.outline,
                )
              : SizedBox.shrink()
          // child: border
          //     ? titleWhite
          //         ? separator4
          //         : borderLight
          //             // ? separator3
          //             ? separator4
          //             : separator2
          //     : const SizedBox.shrink(),
          ),
    );
  }
}
