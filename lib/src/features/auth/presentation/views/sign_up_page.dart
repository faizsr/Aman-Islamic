import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/core/utils/validators/input_validators.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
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
  final authCtlr = Get.find<AuthController>();
  final formKey = GlobalKey<FormState>();
  final nameCltr = TextEditingController();
  final emailCtlr = TextEditingController();
  final passwordCtlr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      enablaBackBtn: true,
      child: Scaffold(
        backgroundColor: AppColors.transparent,
           appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.green),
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
                        AuthTextField(
                          label: 'Name',
                          controller: nameCltr,
                          validator: InputValidator.name,
                        ),
                        vSpace16,
                        AuthTextField(
                          label: 'Email Address',
                          controller: emailCtlr,
                          validator: InputValidator.email,
                        ),
                        vSpace16,
                        vSpace12,
                        AuthTextField(
                          label: 'Password',
                          controller: passwordCtlr,
                          validator: InputValidator.password,
                        ),
                        vSpace28,
                        buildBtn(context),
                        vSpace16,
                        buildOrSeperator(context),
                        vSpace16,
                        buildGoogleSignInBtn(),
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
    return Obx(() {
      return KGradientButton(
        text: 'Sign Up',
        isLoading: authCtlr.isLoading.value,
        onPressed: () {
          if (formKey.currentState!.validate()) {
            final user = UserModel(
              name: nameCltr.text,
              email: emailCtlr.text,
              password: passwordCtlr.text,
            );
            authCtlr.signUp(user);
          }
        },
      );
    });
  }

  KGradientButton buildGoogleSignInBtn() {
    return KGradientButton(
      text: 'Continue with Google',
      disableGradient: false,
      icon: AppIcons.google,
      onPressed: () {
        authCtlr.googleSignIn();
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

  Center buildOrSeperator(BuildContext context) {
    return Center(
      child: Text(
        'OR',
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
      ),
    );
  }
}
