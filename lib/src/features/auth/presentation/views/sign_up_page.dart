import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/verify_otp_page.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_background.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_bg_card.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_layout_builder.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:aman_mobile/src/core/common/k_gradient_button.dart';
import 'package:aman_mobile/src/core/common/k_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final formKey = GlobalKey<FormState>();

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
                  content: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildTitle(context),
                        vSpace4,
                        buildSubTitle(context),
                        vSpace32,
                        AuthTextField(label: 'Name'),
                        vSpace16,
                        AuthTextField(
                          label: 'Email Address',
                          onChanged: (value) {},
                        ),
                        vSpace16,
                        vSpace12,
                        AuthTextField(
                          label: 'Password',
                          onChanged: (value) {},
                        ),
                        vSpace28,
                        buildBtn(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildBtn(BuildContext context) {
    return KGradientButton(
      text: 'Sign Up',
      onPressed: () {
        Get.toNamed(
          AppRouterConstants.verifyOtp,
          arguments: {'otpType': OtpType.signUp, 'phone': '7902427009'},
        );
      },
    );
  }

  Widget buildSubTitle(BuildContext context) {
    return KRichText(
      text1: 'Enter your account details below or ',
      text2: 'Log In',
      text2Opc: 0.8,
      onTap: () => Get.back(),
    );
  }

  Text buildTitle(BuildContext context) {
    return Text(
      'Create an account',
      style: AppTextstyles.subTitleLg.copyWith(color: AppColors.white),
    );
  }
}
