import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    this.label = '',
    this.isPhone = false,
    this.enableSuffix = false,
    this.validator,
    this.controller,
    this.onChanged,
  });

  final String label;
  final bool isPhone;
  final bool enableSuffix;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.white),
          ),
          vSpace8,
        ],
        TextFormField(
          cursorColor: AppColors.white.withValues(alpha: 0.5),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: controller,
          onTapOutside: (event) =>
              FocusManager.instance.primaryFocus?.unfocus(),
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.white),
          decoration: InputDecoration(
            errorStyle: Theme.of(context).textTheme.bodySmall,
            suffixIcon: enableSuffix
                ? KTextButton(
                    padding: EdgeInsets.only(right: 12),
                    label: 'Verify',
                    labelSmall: true,
                  )
                : null,
            contentPadding: const EdgeInsets.all(10),
            focusColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.2),
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.2),
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.2),
              ),
            ),
            prefixIcon: isPhone
                ? Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      '+91',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : null,
            prefixIconConstraints: const BoxConstraints(),
          ),
          validator: validator,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
