import 'dart:developer';

import 'package:aman_mobile/src/core/common/custom_snackbar.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/fetch_current_user_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/get_signed_in_status_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/log_out_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_access_token_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_refresh_token_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/save_signed_in_status_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_in_with_phone_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:aman_mobile/src/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/verify_otp_page.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final SignInWithEmailUsecase signInWithEmailUsecase;
  final SignInWithGoogleUsecase signInWithGoogleUsecase;
  final SignInWithPhoneUsecase signInWithPhoneUsecase;
  final SignUpUsecase signUpUsecase;
  final VerifyOtpUsecase verifyOtpUsecase;
  final ResendOtpUsecase resendOtpUsecase;
  final LogOutUsecase logOutUsecase;
  final GetSignedInStatusUsecase getSignedInStatusUsecase;
  final SaveSignedInStatusUsecase saveSignedInStatusUsecase;
  final SaveAccessTokenUsecase saveAccessTokenUsecase;
  final SaveRefreshTokenUsecase saveRefreshTokenUsecase;
  final FetchCurrentUserUsecase fetchCurrentUserUsecase;

  AuthController({
    required this.signInWithEmailUsecase,
    required this.signInWithGoogleUsecase,
    required this.signInWithPhoneUsecase,
    required this.signUpUsecase,
    required this.verifyOtpUsecase,
    required this.resendOtpUsecase,
    required this.logOutUsecase,
    required this.getSignedInStatusUsecase,
    required this.saveSignedInStatusUsecase,
    required this.saveAccessTokenUsecase,
    required this.saveRefreshTokenUsecase,
    required this.fetchCurrentUserUsecase,
  });

  RxBool isLoading = RxBool(false);
  RxBool isGoogleBtnLoading = RxBool(false);
  RxBool loggedInStatus = RxBool(false);
  Rx<UserModel> user = UserModel().obs;

  @override
  void onInit() async {
    await getLoggedInStatus();
    super.onInit();
  }

  Future<void> getLoggedInStatus() async {
    loggedInStatus.value = await getSignedInStatusUsecase.call();
    if (loggedInStatus.isTrue) fetchCurrentUser();
  }

  Future<void> signUp(UserModel user) async {
    isLoading(true);
    AuthResponseModel result = await signUpUsecase.call(user);
    switch (result.message) {
      case ResponseTypeStatus.success:
        user.token = result.token;
        Get.toNamed(
          AppRouterConstants.verifyOtp,
          arguments: {'otpType': OtpType.signUp, 'user': user},
        );
        showCustomSnackbar(
          content: 'Registration Completed',
          type: SnackType.success,
        );
      case ResponseTypeStatus.alreadyExist:
        showCustomSnackbar(
          content: 'Email Already Exist',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.error:
        showCustomSnackbar(
          content: 'Something Went Wrong',
          type: SnackType.failure,
        );
      default:
    }
    isLoading(false);
  }

  Future<void> verifyOtp(UserModel user, String type) async {
    isLoading(true);
    AuthResponseModel result = await verifyOtpUsecase.call(user, type);

    switch (result.message) {
      case ResponseTypeStatus.success:
        Get.offAllNamed(AppRouterConstants.main);
        showCustomSnackbar(
          content: 'Account Created',
          type: SnackType.success,
        );
        loggedInStatus(true);
        String token = result.token;
        String refreshToken = result.refreshToken;
        log('Token: $token, RefreshToken: $refreshToken');
        loggedInStatus(true);
        // saving token
        await saveAccessTokenUsecase.call(token);
        // saving refresh token
        await saveRefreshTokenUsecase.call(refreshToken);
        // saving login status
        await saveSignedInStatusUsecase.call(true);
        fetchCurrentUser();
      case ResponseTypeStatus.invalidOtp:
        showCustomSnackbar(
          content: 'Verification Failed',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.error:
        showCustomSnackbar(
          content: 'Something Went Wrong',
          type: SnackType.failure,
        );
      default:
    }

    isLoading(false); // disabling button loading
  }

  Future<void> googleSignIn() async {
    isGoogleBtnLoading(true);
    AuthResponseModel result = await signInWithGoogleUsecase.call();

    switch (result.message) {
      case ResponseTypeStatus.success || ResponseTypeStatus.accCreated:
        String token = result.token;
        String refreshToken = result.refreshToken;
        log('Token: $token, RefreshToken: $refreshToken');

        if (result.message == ResponseTypeStatus.success) {
          showCustomSnackbar(
            content: 'Signed In Successfully',
            type: SnackType.success,
          );
          // saving token
          await saveAccessTokenUsecase.call(token);
          // saving refresh token
          await saveRefreshTokenUsecase.call(refreshToken);
          // saving login status
          await saveSignedInStatusUsecase.call(true);
          loggedInStatus(true);
          fetchCurrentUser();
        } else {
          showCustomSnackbar(
            content: 'Account Created',
            type: SnackType.success,
          );
          loggedInStatus(true);
        }

        Get.offAllNamed(AppRouterConstants.main);

      case ResponseTypeStatus.error:
        showCustomSnackbar(
          content: 'Something Went Wrong',
          type: SnackType.failure,
        );
      default:
    }

    isGoogleBtnLoading(false);
  }

  Future<void> emailSignIn(UserModel user) async {
    isLoading(true); // enabling button loading

    AuthResponseModel result = await signInWithEmailUsecase.call(user);

    switch (result.message) {
      case ResponseTypeStatus.success:
        String token = result.token;
        String refreshToken = result.refreshToken;
        log('Token: $token, RefreshToken: $refreshToken');
        loggedInStatus(true);
        // saving token
        await saveAccessTokenUsecase.call(token);
        // saving refresh token
        await saveRefreshTokenUsecase.call(refreshToken);
        // saving login status
        await saveSignedInStatusUsecase.call(true);

        Get.offAllNamed(AppRouterConstants.main);
        showCustomSnackbar(
          content: 'Signed In Successfully',
          type: SnackType.success,
        );
        fetchCurrentUser();

      case ResponseTypeStatus.notVerified:
        user.token = result.token;
        Get.toNamed(AppRouterConstants.verifyOtp, arguments: {
          'user': user,
          'otpType': OtpType.signIn,
        });
        showCustomSnackbar(
          content: 'Please Verify to Continue',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.googleUserNotAuthorized:
        user.token = result.token;
        Get.toNamed(
          AppRouterConstants.verifyOtp,
          arguments: {'user': user, 'otpType': OtpType.signIn},
        );
        showCustomSnackbar(
          content: 'Invalid Credentials',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.notExist:
        showCustomSnackbar(
          content: 'User Not Found',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.emailPassNotMatch:
        showCustomSnackbar(
          content: 'Invalid Credentials',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.error:
        showCustomSnackbar(
          content: 'Something Went Wrong',
          type: SnackType.failure,
        );
      default:
    }

    isLoading(false); // disabling button loading
  }

  Future<void> phoneSignIn(UserModel user) async {
    isLoading(true);

    AuthResponseModel result = await signInWithPhoneUsecase.call(user);
    switch (result.message) {
      case ResponseTypeStatus.success:
        user.token = result.token;
        Get.toNamed(
          AppRouterConstants.verifyOtp,
          arguments: {'user': user, 'otpType': OtpType.signIn},
        );
        showCustomSnackbar(
          content: 'Signed In Successfully',
          type: SnackType.success,
        );
        fetchCurrentUser();
      case ResponseTypeStatus.notExist:
        showCustomSnackbar(
          content: 'User not found',
          type: SnackType.failure,
        );
      case ResponseTypeStatus.error:
        showCustomSnackbar(
          content: 'Something went wrong. Please try again later',
          type: SnackType.failure,
        );
      default:
    }

    isLoading(false);
  }

  Future<void> logout() async {
    loggedInStatus(false);
    await logOutUsecase.call();
    await saveSignedInStatusUsecase.call(false);
    await saveAccessTokenUsecase.call('');
    await saveAccessTokenUsecase.call('');
    log('Logout Successfull');
  }

  Future<void> fetchCurrentUser() async {
    final result = await fetchCurrentUserUsecase.call();
    if (result != null) {
      user.value = result;
    } else {
      // if auth failed
      logout();
      showCustomSnackbar(
        type: SnackType.failure,
        content: 'You have been logged out due to inactivity',
        actionText: 'Login',
        onActionPressed: () => Get.toNamed(AppRouterConstants.signInEmail),
      );
      log('User Logged Out Due To Inactivity');
    }
  }
}
