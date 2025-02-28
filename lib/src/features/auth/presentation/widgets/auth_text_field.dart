import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    this.label = '',
    this.hintText,
    this.isPhone = false,
    this.enableSuffix = false,
    this.validator,
    this.controller,
    this.onChanged,
    this.labelColor,
    this.borderColor,
    this.focusedBorderColor,
    this.maxLines,
    this.padding,
    this.cursorColor,
    this.keyboardType,
  });

  final String label;
  final String? hintText;
  final bool isPhone;
  final bool enableSuffix;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Color? labelColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final int? maxLines;
  final EdgeInsets? padding;
  final Color? cursorColor;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty) ...[
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: labelColor ?? AppColors.white),
            ),
            vSpace8,
          ],
          TextFormField(
            keyboardType: keyboardType,
            cursorColor: cursorColor ?? AppColors.white.withValues(alpha: 0.5),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            controller: controller,
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: labelColor ?? AppColors.white),
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.lightGreen),
              errorStyle: Theme.of(context).textTheme.bodySmall,
              suffixIcon: enableSuffix
                  ? KTextButton(
                      padding: EdgeInsets.only(right: 12),
                      label: 'Verify',
                      labelSmall: true,
                    )
                  : null,
              contentPadding: const EdgeInsets.all(10),
              focusColor: focusedBorderColor ?? AppColors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.white.withValues(alpha: 0.2),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.white.withValues(alpha: 0.2),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.white.withValues(alpha: 0.2),
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.white.withValues(alpha: 0.2),
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.white.withValues(alpha: 0.2),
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
      ),
    );
  }
}
