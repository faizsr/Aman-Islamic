import 'dart:convert';
import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/core/network/network_response_constants.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  AuthRemoteDataSourceImpl({required this.authLocalDataSource});

  final baseUrl = ApiConstants.baseUrl;
  final register = '/register';
  final passwordLogin = '/password-login';
  final phoneLogIn = '/phone-login';
  final googleLoginPath = '/login';
  final otpPath = '/otp';
  final forgetPass = '/forgot-password';
  final resetPass = '/reset-password';
  final user = '/user';

  final dio = Dio();

  final GoogleSignIn googleSignIn = GoogleSignIn();

  @override
  Future<AuthResponseModel> signUp({required UserModel user}) async {
    final String url = '$baseUrl$register';

    try {
      final response = await dio.post(
        url,
        data: user.toMap(),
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
    } on DioException catch (e) {
      // ----- user already exist -----
      if (e.response?.statusCode == 409) {
        final body = e.response?.data;
        log('(if) Body: $body ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.alreadyExist);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }

      log('(not) ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in Manual Sign Up: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> emailLogin({required UserModel user}) async {
    final String url = '$baseUrl$passwordLogin';
    final body = {
      'email': user.email,
      'password': user.password,
    };

    try {
      final response = await dio.post(url, data: body);
      log('Response: ${response.statusCode} ${response.data}');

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

      log('(not) ${response.statusCode} ${response.data}');
    } on DioException catch (e) {
      // ----- user not exist -----
      if (e.response?.statusCode == 404) {
        final body = e.response?.data;
        log('(if) Body: $body ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }

      // ----- auto reset password for google login user at first time -----
      if (e.response?.statusCode == 403) {
        final body = e.response?.data;
        log('(if) Body: $body ${e.response?.statusCode}');
        return AuthResponseModel(
          message: ResponseTypeStatus.googleUserNotAuthorized,
          token: body['token'],
        );
      }

      // ----- email or password didn't match || user not verified -----
      if (e.response?.statusCode == 401) {
        final body = e.response?.data;
        log('(if) Body: $body ${e.response?.statusCode}');
        if (body['message'] == 'User not verified! OTP send.') {
          return AuthResponseModel(
            message: ResponseTypeStatus.notVerified,
            token: body['token'],
          );
        }
        if (body['message'] == "Username or password didn't match! ") {
          return AuthResponseModel(
            message: ResponseTypeStatus.emailPassNotMatch,
          );
        }
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }
    } catch (e) {
      log('Error in email login: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> phoneLogin({required UserModel user}) async {
    final String url = '$baseUrl$phoneLogIn';
    final body = {'phone': user.phone};

    try {
      final response = await dio.post(url, data: body);
      if (response.statusCode == 200) {
        final body = response.data;
        log('Successfully Logged In (phone): $body');
        return AuthResponseModel(
          message: ResponseTypeStatus.success,
          token: body['token'],
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        log('---- User Not Found ----');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }
      log('Error in Sign In With Phone ${e.response?.data}');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<AuthResponseModel> googleLogin() async {
    log('Google sign in: ${googleSignIn.clientId}');
    final String url = '$baseUrl$googleLoginPath';

    try {
      final user = await googleSignIn.signIn();
      log('User: $user');
      if (user != null) {
        log('Google Sign In Successfull $user ${await googleSignIn.isSignedIn()}');

        UserModel userModel = UserModel(
          name: user.displayName ?? '',
          email: user.email,
          profileUrl: user.photoUrl ?? '',
        );
        try {
          final response = await dio.post(url, data: userModel.toMap());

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
        } on DioException catch (e) {
          // ----- registering new user -----
          if (e.response?.statusCode == 201) {
            final body = e.response?.data;
            log('Body: $body ${e.response?.statusCode}');
            return AuthResponseModel(
              message: ResponseTypeStatus.accCreated,
              token: body['token'],
              refreshToken: body['refreshToken'],
              user: UserModel.fromJson(body['user']),
            );
          }

          // ----- internal error -----
          if ((e.response?.statusCode ?? 0) >= 500) {
            log('Body: ${e.response?.data} ${e.response?.statusCode}');
            return AuthResponseModel(message: ResponseTypeStatus.error);
          }
          log('${e.response?.statusCode} ${e.response?.data}');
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
  Future<AuthResponseModel> verfiyOtp(
      {required UserModel user, required String type}) async {
    final String url = '$baseUrl$otpPath';
    final body = {
      'otp': user.otp,
      'password': user.password,
      'email': user.email,
      'action': 'register',
    };
    final headers = {'Authorization': 'Bearer ${user.token}'};

    try {
      final response = await dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );

      // ----- verify success -----
      if (response.statusCode == 200) {
        log('(if) verifcation sucess');
        log('Body: ${response.data}');
        return AuthResponseModel(
          message: ResponseTypeStatus.success,
          token: response.data['token'],
          refreshToken: response.data['refreshToken'],
        );
      }
    } on DioException catch (e) {
      // ----- invalid otp -----
      if (e.response?.statusCode == 401) {
        log('(if) invalid otp');
        return AuthResponseModel(message: ResponseTypeStatus.invalidOtp);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }
      log('(not) ${e.response?.statusCode} ${e.response?.data}');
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
        data: body,
        options: Options(headers: headers),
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
    } on DioException catch (e) {
      // ----- user not found -----
      if (e.response?.statusCode == 404) {
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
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
        data: body,
      );

      // ----- verify success -----
      if (response.statusCode == 200) {
        log('(if) Otp Send Successfully');
        var body = response.data;
        log('Body: $body');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
    } on DioException catch (e) {
      // ----- invalid otp -----
      if (e.response?.statusCode == 404) {
        log('(if) User Not Found ${e.response?.data}');
        return AuthResponseModel(message: ResponseTypeStatus.notExist);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }
      log('(not) ${e.response?.statusCode} ${e.response?.data}');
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

    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.patch(
        url,
        data: body,
        options: Options(headers: headers),
      );

      // ----- change password success -----
      if (response.statusCode == 200) {
        log('(if) Password changed successfully: ${response.statusCode} ${response.data}');
        return AuthResponseModel(message: ResponseTypeStatus.success);
      }
    } on DioException catch (e) {
      // ----- incorrect old password -----
      if (e.response?.statusCode == 401) {
        log('(if) Incorrect Old Password ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.notAuthorized);
      }

      // ----- internal error -----
      if ((e.response?.statusCode ?? 0) >= 500) {
        log('(if) Body: ${e.response?.data} ${e.response?.statusCode}');
        return AuthResponseModel(message: ResponseTypeStatus.error);
      }
      log('(not) ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Error in verify: $e');
    }
    return AuthResponseModel(message: ResponseTypeStatus.error);
  }

  @override
  Future<void> logOut() async {
    await googleSignIn.signOut();
  }

  @override
  Future<UserModel?> fetchCurrentUser() async {
    final url = '$baseUrl$user';
    final token = await authLocalDataSource.getAccessToken();
    final refreshToken = await authLocalDataSource.getRefreshToken();
    final headers = {
      'Authorization': 'Bearer $token',
      'refreshToken': 'Bearer $refreshToken',
    };

    try {
      final response = await dio.get(url, options: Options(headers: headers));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        final user = UserModel.fromJson(data);
        final accessToken = response.data['accessToken'];
        final refreshToken = response.data['refreshToken'];
        if (accessToken != null && refreshToken != null) {
          await authLocalDataSource.saveAccessToken(accessToken);
          await authLocalDataSource.saveRefreshToken(refreshToken);
        }
        return user;
      }
    } on DioException catch (e) {
      log('Dio exception on fetching current user data: ${e.response?.statusCode} ${e.response?.data}');
    } catch (e) {
      log('Exception on fetching current user data: $e');
    }
    return null;
  }
}
