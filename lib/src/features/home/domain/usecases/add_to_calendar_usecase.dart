import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class AddToCalendarUsecase {
  final RewardRepository rewardRepository;

  AddToCalendarUsecase({required this.rewardRepository});

  Future<RewardCalendarModel?> call(Map<String, dynamic> requestData) {
    return rewardRepository.addToCalendar(requestData);
  }
}
