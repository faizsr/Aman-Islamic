import 'package:aman_mobile/src/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:aman_mobile/src/features/auth/data/models/user_model.dart';
import 'package:aman_mobile/src/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource authLocalDataSource;
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({
    required this.authLocalDataSource,
    required this.authRemoteDataSource,
  });

  @override
  Future<AuthResponseModel> emailLogin({required UserModel user}) async {
    return await authRemoteDataSource.emailLogin(user: user);
  }

  @override
  Future<AuthResponseModel> forgetPassword({required UserModel user}) async {
    return await authRemoteDataSource.forgetPassword(user: user);
  }

  @override
  Future<AuthResponseModel> googleLogin() async {
    return await authRemoteDataSource.googleLogin();
  }

  @override
  Future<AuthResponseModel> phoneLogin({required UserModel user}) async {
    return await authRemoteDataSource.phoneLogin(user: user);
  }

  @override
  Future<AuthResponseModel> resendOtp({required UserModel user}) async {
    return await authRemoteDataSource.resendOtp(user: user);
  }

  @override
  Future<AuthResponseModel> resetPassword({required UserModel user}) async {
    return await authRemoteDataSource.resetPassword(user: user);
  }

  @override
  Future<AuthResponseModel> signUp({required UserModel user}) async {
    return await authRemoteDataSource.signUp(user: user);
  }

  @override
  Future<AuthResponseModel> verfiyOtp({required UserModel user}) async {
    return await authRemoteDataSource.verfiyOtp(user: user);
  }

  @override
  Future<void> logOut() async {
    return await authRemoteDataSource.logOut();
  }
}
