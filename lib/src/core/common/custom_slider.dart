import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

class CustomSlider extends StatefulWidget {
  final double value;
  final void Function(double)? onChanged;

  const CustomSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 4,
        padding: EdgeInsets.zero,
        activeTrackColor: AppColors.green,
        thumbColor: AppColors.green,
        inactiveTrackColor:
            Theme.of(context).colorScheme.outline.withValues(alpha: 0.1),
        trackShape: RectangularSliderTrackShape(),
        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
        tickMarkShape: RoundSliderTickMarkShape(tickMarkRadius: 2),
        activeTickMarkColor: AppColors.green,
        inactiveTickMarkColor: AppColors.green,
      ),
      child: Slider(
        min: 1,
        max: 4,
        divisions: 3,
        value: widget.value,
        onChanged: widget.onChanged,
      ),
    );
  }
}
