import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:flutter/material.dart';

class DuaViewTile extends StatelessWidget {
  const DuaViewTile({
    super.key,
    required this.dua,
    required this.index,
  });

  final int index;
  final DuaModel dua;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
          decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8)),
          child: Text(
            '${index + 1}. ${dua.title}',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
        vSpace12,
        Container(
          padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.teal.withValues(alpha: 0.3),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  dua.arabic,
                  textAlign: TextAlign.end,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              vSpace20,
              Text(
                'Translation',
                style: TextStyle(color: AppColors.lightGreen),
              ),
              vSpace2,
              Text(
                dua.translation,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (dua.benefits.isNotEmpty) ...[
                vSpace20,
                Text(
                  'Benefits',
                  style: TextStyle(color: AppColors.lightGreen),
                ),
                vSpace2,
                Text(
                  dua.benefits,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ]
            ],
          ),
        )
      ],
    );
  }
}
