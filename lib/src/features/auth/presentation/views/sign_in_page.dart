import 'package:aman_mobile/src/core/router/app_router_constants.dart';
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
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum SignInType { email, phone }

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final authCtlr = Get.find<AuthController>();
  final rewardCtlr = Get.find<RewardController>();
  final formKey = GlobalKey<FormState>();
  final emailCtlr = TextEditingController();
  final passwordCtlr = TextEditingController();
  final phoneCtlr = TextEditingController();
  final arguments = Get.arguments;
  SignInType signIntype = SignInType.email;
  bool isPhone = false;

  @override
  void initState() {
    if (arguments != null) {
      signIntype = arguments['signInType'] as SignInType;
      isPhone = signIntype == SignInType.phone;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      enablaBackBtn: true,
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.green),
        body: SafeArea(
          child: AuthLayoutBuilder(
            child: AuthBgCard(
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildTitle(context),
                    vSpace4,
                    buildSubTitle(context),
                    vSpace28,
                    if (!isPhone) ...[
                      AuthTextField(
                        label: 'Email',
                        controller: emailCtlr,
                        validator: InputValidator.email,
                      ),
                      vSpace16,
                      AuthTextField(
                        label: 'Password',
                        controller: passwordCtlr,
                      ),
                    ],
                    if (isPhone) ...[
                      AuthTextField(
                        label: 'Phone',
                        controller: phoneCtlr,
                        validator: InputValidator.phone,
                      ),
                    ],
                    vSpace28,
                    buildBtn(context),
                    vSpace16,
                    buildOrSeperator(context),
                    vSpace16,
                    buildGoogleSignInBtn(),
                    // vSpace16,
                    // buildPhoneAuthBtn(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildGoogleSignInBtn() {
    return Obx(() {
      return KGradientButton(
        text: 'Continue with Google',
        disableGradient: false,
        icon: AppIcons.google,
        isLoading: authCtlr.isGoogleBtnLoading.value,
        onPressed: () async {
          await authCtlr.googleSignIn();
          if (authCtlr.loggedInStatus.value) {
            authCtlr.fetchCurrentUser();
            rewardCtlr.connectSocket();
            rewardCtlr.getTotalRewards();
            rewardCtlr.fetchRewardCalendar();
          }
        },
      );
    });
  }

  KGradientButton buildPhoneAuthBtn() {
    return KGradientButton(
      text: isPhone ? 'Continue with Email' : 'Continue with Phone',
      disableGradient: false,
      icon: AppIcons.phone,
      onPressed: () {
        if (isPhone) {
          Get.back();
        } else {
          Get.toNamed(
            AppRouterConstants.signInPhone,
            arguments: {'signInType': SignInType.phone},
          );
        }
      },
    );
  }

  Widget buildBtn(BuildContext context) {
    return Obx(() {
      return KGradientButton(
        text: 'Sign In',
        isLoading: authCtlr.isLoading.value,
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            if (isPhone) {
              final user = UserModel(phone: phoneCtlr.text);
              authCtlr.phoneSignIn(user);
            } else {
              final user = UserModel(
                email: emailCtlr.text,
                password: passwordCtlr.text,
              );
              await authCtlr.emailSignIn(user);
              if (authCtlr.loggedInStatus.value) {
                authCtlr.fetchCurrentUser();
                rewardCtlr.connectSocket();
                rewardCtlr.getTotalRewards();
                rewardCtlr.fetchRewardCalendar();
              }
            }
          }
        },
      );
    });
  }

  KRichText buildSubTitle(BuildContext context) {
    return KRichText(
      text1: 'Login below or ',
      text2: 'Create an account',
      text2Opc: 0.8,
      onTap: () => Get.toNamed(AppRouterConstants.signUp),
    );
  }

  Text buildTitle(BuildContext context) {
    return Text(
      'Welcome back!',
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
