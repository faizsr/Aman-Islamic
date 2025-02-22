import 'package:aman_mobile/src/core/network/network_response_constants.dart';

class UserModel {
  final String name;
  String email;
  String phone;
  String password;
  String newPassword;
  final String profileUrl;
  String otp;
  String token;
  final String refreshToken;

  UserModel({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.newPassword = '',
    this.profileUrl = '',
    this.otp = '',
    this.token = '',
    this.refreshToken = '',
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      email: json['email'],
      phone: json['phone'] ?? '',
      profileUrl: json['photo'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'photo': profileUrl,
    };
  }
}

class AuthResponseModel {
  final ResponseTypeStatus message;
  final String token;
  final String refreshToken;
  final UserModel? user;

  AuthResponseModel({
    required this.message,
    this.token = 'Unknown',
    this.refreshToken = 'Unknown',
    this.user,
  });
}
