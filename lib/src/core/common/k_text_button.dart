import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KTextButton extends StatelessWidget {
  const KTextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
        minimumSize: const Size(0, 0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(
            color: AppColors.lightGreen.withValues(alpha: 0.6),
          ),
        ),
      ),
      icon: Iconify(
        AppIcons.filter,
        size: 16,
      ),
      onPressed: () {},
      label: Text(
        'Filter',
        style:
            Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: sfPro),
      ),
    );
  }
}
