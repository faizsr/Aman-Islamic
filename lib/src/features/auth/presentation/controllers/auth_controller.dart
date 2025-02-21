import 'package:aman_mobile/src/features/auth/domain/usecases/log_out_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_phone_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/verify_otp_page.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final SignInWithEmailUsecase signInWithEmailUsecase;
  final SignInWithGoogleUsecase signInWithGoogleUsecase;
  final SignInWithPhoneUsecase signInWithPhoneUsecase;
  final SignUpUsecase signUpUsecase;
  final VerifyOtpPage verifyOtpPage;
  final ResendOtpUsecase resendOtpUsecase;
  final LogOutUsecase logOutUsecase;

  AuthController({
    required this.signInWithEmailUsecase,
    required this.signInWithGoogleUsecase,
    required this.signInWithPhoneUsecase,
    required this.signUpUsecase,
    required this.verifyOtpPage,
    required this.resendOtpUsecase,
    required this.logOutUsecase,
  });
}
