import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class KRadioListTile<T> extends StatelessWidget {
  const KRadioListTile({
    super.key,
    required this.title,
    this.subTitle = '',
    required this.value,
    required this.groupValue,
    this.border = false,
    required this.onChanged,
  });

  final String title;
  final String subTitle;
  final dynamic value;
  final dynamic groupValue;
  final bool border;
  final void Function(T?) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: border
            ? Border.all(color: Theme.of(context).colorScheme.outline)
            : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Theme(
        data: ThemeData(
          splashColor: AppColors.transparent,
          highlightColor: AppColors.transparent,
        ),
        child: RadioGroup<T>(
          groupValue: groupValue,
          onChanged: onChanged,
          child: RadioListTile<T>(
            activeColor: AppColors.green,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontFamily: sfPro),
            ),
            subtitle: subTitle.isNotEmpty
                ? Text(
                    subTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFamily: sfPro,
                      color: AppColors.lightGreen,
                    ),
                  )
                : null,
            value: value,

            splashRadius: 0,
            visualDensity: const VisualDensity(
              horizontal: VisualDensity.minimumDensity,
              vertical: VisualDensity.minimumDensity,
            ),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
    );
  }
}
