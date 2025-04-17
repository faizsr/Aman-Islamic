import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';

class GetAppThemeUsecase {
  final UserRepository userRepository;

  GetAppThemeUsecase({required this.userRepository});

  Future<String> call() async {
    return await userRepository.getAppTheme();
  }
}
