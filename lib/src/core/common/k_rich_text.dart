import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class KRichText extends StatelessWidget {
  const KRichText({
    super.key,
    this.onTap,
    this.text2 = '',
    this.text1 = '',
    this.text2Opc = 1.0,
    this.textAlign = TextAlign.start,
    this.padding = EdgeInsets.zero,
    this.disableUnderline = false,
    this.text1Color,
    this.text2Color,
    this.textStyle,
  });

  final String text1;
  final String text2;
  final double text2Opc;
  final TextAlign textAlign;
  final void Function()? onTap;
  final EdgeInsetsGeometry padding;
  final bool disableUnderline;
  final Color? text1Color;
  final Color? text2Color;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: RichText(
        textAlign: textAlign,
        text: TextSpan(
          recognizer: TapGestureRecognizer()..onTap = onTap,
          style: textStyle ?? TextStyle(fontFamily: bricolageGrotesque),
          children: [
            if (text1.isNotEmpty)
              TextSpan(
                text: text1,
                recognizer: TapGestureRecognizer()..onTap = onTap,
                style: TextStyle(
                  color:
                      text1Color ?? AppColors.white.withValues(alpha: text2Opc),
                ),
              ),
            if (text2.isNotEmpty)
              TextSpan(
                text: text2,
                recognizer: TapGestureRecognizer()..onTap = onTap,
                style: TextStyle(
                  color: text2Color ?? AppColors.white,
                  decoration: disableUnderline
                      ? null
                      : TextDecoration.underline,
                  decorationColor: text2Color ?? AppColors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
