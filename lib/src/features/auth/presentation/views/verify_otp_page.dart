// import 'package:community_marketplace_mobile/src/core/common/k_back_button.dart';
// import 'package:community_marketplace_mobile/src/core/styles/app_colors.dart';
// import 'package:community_marketplace_mobile/src/core/styles/app_text_styles.dart';
// import 'package:community_marketplace_mobile/src/core/utils/constants/app_constants.dart';
// import 'package:community_marketplace_mobile/src/core/styles/app_background.dart';
// import 'package:community_marketplace_mobile/src/features/auth/domain/entities/user_entity.dart';
// import 'package:community_marketplace_mobile/src/features/auth/presentation/controllers/auth_controller.dart';
// import 'package:community_marketplace_mobile/src/features/auth/presentation/widgets/auth_bg_card.dart';
// import 'package:community_marketplace_mobile/src/features/auth/presentation/widgets/auth_otp_field.dart';
// import 'package:community_marketplace_mobile/src/features/auth/presentation/widgets/k_gradient_button.dart';
// import 'package:community_marketplace_mobile/src/features/auth/presentation/widgets/k_rich_text.dart';
// import 'package:flutter/material.dart.';
// import 'package:provider/provider.dart';

// enum OtpType { login, signUp }

// class VerifyOtpPage extends StatefulWidget {
//   const VerifyOtpPage({
//     super.key,
//     required this.otpType,
//     required this.phoneNumber,
//   });

//   final OtpType otpType;
//   final String phoneNumber;

//   @override
//   State<VerifyOtpPage> createState() => _VerifyOtpPageState();
// }

// class _VerifyOtpPageState extends State<VerifyOtpPage> {
//   final otpCtlr = TextEditingController();
//   String otp = '';

//   @override
//   Widget build(BuildContext context) {
//     return AppBackground(
//       enableImg: true,
//       child: Scaffold(
//         backgroundColor: AppColors.transparent,
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Back Button
//             const KBackButton(),
//             // Card
//             AuthBgCard(
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   buildTitle(context, widget.otpType),
//                   vSpace4,
//                   buildSubTitle(),
//                   vSpace32,
//                   AuthOtpField(
//                     controller: otpCtlr,
//                     onChanged: (val) {
//                       otp = val;
//                       setState(() {});
//                     },
//                   ),
//                   vSpace40,
//                   vSpace12,
//                   buildVerifyBtn(context),
//                   vSpace16,
//                   buildResentBtn(context),
//                   vSpace16,
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildVerifyBtn(BuildContext context) {
//     return Consumer<AuthController>(
//       builder: (context, value, child) {
//         return KGradientButton(
//           text: 'Verify',
//           isLoading: value.isLoading,
//           onPressed: () {
//             if (otp.length == 6) {
//               UserEntity user = UserEntity(
//                 otp: int.parse(otpCtlr.text),
//                 phone: widget.phoneNumber,
//               );
//               value.verifyOtp(context, user, widget.otpType);
//             }
//           },
//         );
//       },
//     );
//   }

//   KRichText buildResentBtn(BuildContext context) {
//     return KRichText(
//       text2: 'Request new code',
//       text2Opc: 0.8,
//       onTap: () {},
//     );
//   }

//   KRichText buildSubTitle() {
//     return const KRichText(
//       textAlign: TextAlign.center,
//       padding: EdgeInsets.symmetric(horizontal: 10),
//       text1: 'Enter your 4-digit number sent your phone number +91*******09',
//     );
//   }

//   Text buildTitle(BuildContext context, OtpType otpType) {
//     return Text(
//       otpType == OtpType.login ? 'Login with OTP' : 'Verify your account',
//       style: AppTextStyles.title(context),
//     );
//   }
// }
