import 'dart:convert';
import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  AuthRemoteDataSourceImpl({required this.authLocalDataSource});

  final baseUrl = NetworkConstants.baseUrl;
  final register = '/register';
  final passwordLogin = '/password-login';
  final phoneLogIn = '/phone-login';
  final googleLoginPath = '/login';
  final otpPath = '/otp';
  final forgetPass = '/forgot-password';
  final resetPass = '/reset-password';

  final GoogleSignIn googleSignIn = GoogleSignIn();

  final dio = Dio();

  @override
  Future<AuthResponseModel> signUp({required UserModel user}) async {
    final String url = '$baseUrl$register';

    try {
      final response = await dio.post(
        url,
        options: Options(extra: user.toMap()),
      );

      // ----- register success (sending otp) -----
      if (response.statusCode == 200) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(
          message: ResponseTypeStatus.success,
          token: body['token'],
        );
      }

      // ----- user already exist -----
      if (response.statusCode == 409) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.alreadyExist);
      }

      // ----- internal error -----
      if (response.statusCode == 500) {
        log('(if) Body: ${response.data} ${response.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }

      log('(not) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in Manual Sign Up: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> emailLogin({required UserModel user}) async {
    final String url = '$baseUrl$passwordLogin';
    try {
      final response = await dio.post(
        url,
        options: Options(extra: user.toMap()),
      );

      // ----- login success -----
      if (response.statusCode == 200) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(
          message: ResponseTypeStatus.success,
          token: body['token'],
          refreshToken: body['refreshToken'],
          user: UserModel.fromJson(body['user']),
        );
      }

      // ----- user not exist -----
      if (response.statusCode == 404) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }

      // ----- auto reset password for google login user at first time -----
      if (response.statusCode == 403) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(
          message: ResponseTypeStatus.googleUserNotAuthorized,
          token: body['token'],
        );
      }

      // ----- email or password didn't match || user not verified -----
      if (response.statusCode == 401) {
        final body = response.data;
        log('(if) Body: $body ${response.statusCode}');
        if (body['message'] == 'User not verified! OTP send.') {
          return AuthResponseModel(
            message: ResponseTypeStatus.notVerified,
            token: body['token'],
          );
        }
        if (body['message'] == "Username or password didn't match! ") {
          return AuthResponseModel(
              message: ResponseTypeStatus.emailPassNotMatch);
        }
      }

      log('(not) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in email login: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> phoneLogin({required UserModel user}) async {
    final String url = '$baseUrl$phoneLogIn';

    try {
      final response = await dio.post(url, data: {'phone': user.phone});
      log('StatusCode: ${response.statusCode}');
      if (response.statusCode == 200) {
        log('Successfully Logged In (phone): ${response.data}');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        log('---- User Not Found ----');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }
      log('Error in Sign In With Phone ${e.response?.data}');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> googleLogin() async {
    final String url = '$baseUrl$googleLoginPath';

    try {
      final user = await googleSignIn.signIn();
      if (user != null) {
        log('Google Sign In Successfull $user ${await googleSignIn.isSignedIn()}');

        UserModel userModel = UserModel(
          name: user.displayName ?? '',
          email: user.email,
          profileUrl: user.photoUrl ?? '',
        );
        try {
          final response = await dio.post(
            url,
            options: Options(extra: userModel.toMap()),
          );

          // ----- If user already exist -----
          if (response.statusCode == 200) {
            final body = response.data;
            log('Body: $body ${response.statusCode}');
            log('Token: ${body['token']}');
            return AuthResponseModel(
              message: ResponseTypeStatus.success,
              token: body['token'],
              refreshToken: body['refreshToken'],
              user: UserModel.fromJson(body['user']),
            );
          }

          // ----- registering new user -----
          if (response.statusCode == 201) {
            final body = response.data;
            log('Body: $body ${response.statusCode}');
            return AuthResponseModel(
              message: ResponseTypeStatus.accCreated,
              token: body['token'],
              refreshToken: body['refreshToken'],
              user: UserModel.fromJson(body['user']),
            );
          }

          // ----- internal error -----
          if (response.statusCode == 500) {
            log('Body: ${response.data} ${response.statusCode}');
            return AuthResponseModel(message: ResponseTypeStatus.error);
          }
          log('${response.statusCode} ${response.data}');
        } catch (e) {
          log('Error in google login from backend: $e');
        }
      }
    } catch (e) {
      log('Error in google login $e');
    }

    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> verfiyOtp({required UserModel user}) async {
    final String url = '$baseUrl$otpPath';
    log('Email: ${user.otp}');
    final body = {
      'otp': user.otp,
      'password': user.password,
      'email': user.email,
    };
    final headers = {'Authorization': 'Bearer ${user.token}'};

    try {
      final response = await dio.post(
        url,
        options: Options(extra: body, headers: headers),
      );

      // ----- verify success -----
      if (response.statusCode == 200) {
        log('(if) verifcation sucess');
        log('Body: ${response.data}');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
      // ----- invalid otp -----
      if (response.statusCode == 401) {
        log('(if) invalid otp');
        return AuthResponseModel(message: ResponseTypeStatus.invalidOtp);
      }
      log('(not) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in verify: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> resendOtp({required UserModel user}) async {
    final String url = '$baseUrl$otpPath';
    final body = {'email': user.email};
    final headers = {'Authorization': 'Bearer ${user.token}'};

    try {
      final response = await dio.patch(
        url,
        options: Options(extra: body, headers: headers),
      );

      // ----- resend success -----
      if (response.statusCode == 200) {
        final body = jsonDecode(response.data);
        log('(if) Body: $body ${response.statusCode}');
        return AuthResponseModel(
          message: ResponseTypeStatus.success,
          token: body['token'],
        );
      }
      // ----- user not found -----
      if (response.statusCode == 404) {
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }
    } catch (e) {
      log('Error in resend otp: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> forgetPassword({required UserModel user}) async {
    final String url = '$baseUrl$forgetPass';
    final body = {'email': user.email};

    try {
      final response = await dio.post(
        url,
        options: Options(extra: body),
      );

      // ----- verify success -----
      if (response.statusCode == 200) {
        log('(if) Otp Send Successfully');
        var body = response.data;
        log('Body: $body');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
      // ----- invalid otp -----
      if (response.statusCode == 404) {
        log('(if) User Not Found ${response.data}');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }
      log('(not) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in verify: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> resetPassword({required UserModel user}) async {
    final String url = '$baseUrl$resetPass';
    final body = {
      'oldPassword': user.password,
      'newPassword': user.newPassword
    };

    final token = await authLocalDataSource.getUserToken();
    final refreshToken = await authLocalDataSource.getUserRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.patch(
        url,
        options: Options(extra: body, headers: headers),
      );

      // ----- change password success -----
      if (response.statusCode == 200) {
        log('(if) Password changed successfully: ${response.statusCode} ${response.data}');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
      // ----- incorrect old password -----
      if (response.statusCode == 401) {
        log('(if) Incorrect Old Password ${response.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.notAuthorized);
      }
      log('(not) ${response.statusCode} ${response.data}');
    } catch (e) {
      log('Error in verify: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<void> logOut() async {
    await googleSignIn.signOut();
  }
}
