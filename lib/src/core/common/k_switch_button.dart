import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class KSwitchButton extends StatelessWidget {
  const KSwitchButton({
    super.key,
    required this.value,
    this.onChanged,
  });

  final bool value;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.8,
      child: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        inactiveThumbColor: AppColors.lightGreen,
        inactiveTrackColor: AppColors.lightGreen.withValues(alpha: 0.1),
        activeColor: Theme.of(context).appBarTheme.foregroundColor,
        activeTrackColor: AppColors.lightGreen.withValues(alpha: 0.1),
        trackOutlineColor:
            WidgetStatePropertyAll(Theme.of(context).colorScheme.outline),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
