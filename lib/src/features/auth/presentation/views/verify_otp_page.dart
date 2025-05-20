import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_gradient_button.dart';
import 'package:aman_mobile/src/core/common/k_rich_text.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/validators/input_validators.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_background.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_bg_card.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_layout_builder.dart';
import 'package:aman_mobile/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/reward_controller.dart';
import 'package:flutter/material.dart.';
import 'package:get/get.dart';

enum OtpType { signIn, signUp }

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final otpCtlr = TextEditingController();
  final authCtlr = Get.find<AuthController>();
  final rewardCtlr = Get.find<RewardController>();
  final formKey = GlobalKey<FormState>();
  final arguments = Get.arguments;
  late OtpType otpType;
  late UserModel user;

  @override
  void initState() {
    log('Verify Otp Page Init');
    otpType = arguments['otpType'] as OtpType;
    user = arguments['user'] as UserModel;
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
                        buildTitle(context, otpType),
                        vSpace4,
                        buildSubTitle(otpType),
                        vSpace20,
                        AuthTextField(
                          controller: otpCtlr,
                          validator: InputValidator.pin,
                          keyboardType: TextInputType.number,
                        ),
                        vSpace8,
                        buildTimerWidget(context),
                        vSpace20,
                        buildVerifyBtn(context),
                        vSpace16,
                        buildResentBtn(context),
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
    return Obx(() {
      return KGradientButton(
        text: 'Verify',
        isLoading: authCtlr.isLoading.value,
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            String type = '';
            if (otpType == OtpType.signIn) {
              type = 'login';
            } else if (otpType == OtpType.signUp) {
              type = 'register';
            }
            user.otp = otpCtlr.text;
            await authCtlr.verifyOtp(user, type);
            if (authCtlr.loggedInStatus.value) {
              authCtlr.fetchCurrentUser();
              rewardCtlr.connectSocket();
              rewardCtlr.getTotalRewards();
              rewardCtlr.fetchRewardCalendar();
            }
          }
        },
      );
    });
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
