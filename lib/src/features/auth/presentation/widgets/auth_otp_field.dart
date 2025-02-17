// import 'package:community_marketplace_mobile/src/core/styles/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:pinput/pinput.dart';

// class AuthOtpField extends StatelessWidget {
//   const AuthOtpField({
//     super.key,
//     this.controller,
//     this.onChanged,
//   });

//   final TextEditingController? controller;
//   final void Function(String)? onChanged;

//   @override
//   Widget build(BuildContext context) {
//     return Pinput(
//       length: 6,
//       controller: controller,
//       onTapOutside: (event) => FocusScope.of(context).unfocus(),
//       defaultPinTheme: PinTheme(
//         height: 40,
//         width: 40,
//         margin: const EdgeInsets.symmetric(horizontal: 2),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
//         ),
//       ),
//       focusedPinTheme: PinTheme(
//         height: 40,
//         width: 40,
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(color: AppColors.white.withValues(alpha: 0.5)),
//         ),
//       ),
//       onChanged: onChanged,
//     );
//   }
// }
