import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KSearchField extends StatelessWidget {
  const KSearchField({
    super.key,
    this.onChanged,
  });

  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return CupertinoSearchTextField(
      backgroundColor: AppColors.green.withValues(alpha: 0.1),
      prefixInsets: EdgeInsetsDirectional.zero,
      suffixInsets: const EdgeInsetsDirectional.only(end: 10),
      prefixIcon: Container(
        margin: const EdgeInsets.only(left: 10, right: 5),
        width: 18,
        child: Iconify(AppIcons.search, color: AppColors.lightGreen),
      ),
      suffixIcon: const Icon(CupertinoIcons.xmark_circle_fill),
      autofocus: true,
      placeholderStyle: Theme.of(context)
          .textTheme
          .bodyMedium
          ?.copyWith(fontFamily: sfPro, color: AppColors.lightGreen),
      style:
          Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: sfPro),
      onChanged: onChanged,
    );
  }
}
