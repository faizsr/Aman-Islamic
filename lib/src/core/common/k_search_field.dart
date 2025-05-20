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
    this.controller,
    this.placeholder,
    this.autofocus = true,
  });

  final bool autofocus;
  final String? placeholder;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium;

    return CupertinoSearchTextField(
      controller: controller,
      cursorColor: textStyle?.color?.withValues(alpha: 0.2),
      backgroundColor: AppColors.lightGreen.withValues(alpha: 0.1),
      prefixInsets: EdgeInsetsDirectional.zero,
      suffixInsets: const EdgeInsetsDirectional.only(end: 10),
      prefixIcon: Container(
        width: 18,
        margin: const EdgeInsets.only(left: 10, right: 4),
        child: Iconify(AppIcons.search, color: AppColors.lightGreen),
      ),
      suffixIcon: Icon(
        CupertinoIcons.xmark_circle_fill,
        color: AppColors.lightGreen,
      ),
      autofocus: autofocus,
      placeholder: placeholder,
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
