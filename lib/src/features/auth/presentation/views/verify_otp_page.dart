import 'package:aman_mobile/src/core/common/k_gradient_button.dart';
import 'package:aman_mobile/src/core/common/k_rich_text.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_background.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_bg_card.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_layout_builder.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:flutter/material.dart.';
import 'package:get/get.dart';

enum OtpType { signIn, signUp }

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final arguments = Get.arguments;
  late OtpType otpType = arguments['otpType'] as OtpType;
  late String phone = arguments['phone'] as String;

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      enablaBackBtn: true,
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        appBar: AppBar(toolbarHeight: 0),
        body: SafeArea(
          child: AuthLayoutBuilder(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthBgCard(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildTitle(context, otpType),
                      vSpace4,
                      buildSubTitle(otpType),
                      vSpace20,
                      AuthTextField(),
                      vSpace8,
                      buildTimerWidget(context),
                      vSpace20,
                      buildVerifyBtn(context),
                      vSpace16,
                      buildResentBtn(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Align buildTimerWidget(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '00:59',
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: AppColors.white),
      ),
    );
  }

  Widget buildVerifyBtn(BuildContext context) {
    return KGradientButton(
      text: 'Verify',
      onPressed: () {},
    );
  }

  Widget buildResentBtn(BuildContext context) {
    return Center(
      child: KRichText(
        text2: 'Request new code',
        text2Opc: 0.8,
        onTap: () {},
      ),
    );
  }

  KRichText buildSubTitle(OtpType otpType) {
    return KRichText(
      text1: 'Enter your 6-digit OTP',
      text2Opc: 0.8,
      onTap: () => Get.back(),
    );
  }

  Text buildTitle(BuildContext context, OtpType otpType) {
    return Text(
      otpType == OtpType.signIn ? 'Verify to Sign In!' : 'Verify to Sign Up!',
      style: AppTextstyles.subTitleLg.copyWith(color: AppColors.white),
    );
  }
}
