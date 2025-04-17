import 'package:aman_mobile/src/features/profile/domain/repositories/user_repository.dart';

class SaveAppThemeUsecase {
  final UserRepository userRepository;

  SaveAppThemeUsecase({required this.userRepository});

  Future<void> call(String theme) async {
    return await userRepository.saveAppTheme(theme);
  }
}
