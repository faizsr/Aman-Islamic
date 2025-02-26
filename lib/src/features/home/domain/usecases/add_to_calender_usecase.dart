import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class AddToCalenderUsecase {
  final RewardRepository rewardRepository;

  AddToCalenderUsecase({required this.rewardRepository});

  Future<RewardCalendarModel?> call(Map<String,dynamic> requestData) {
    return rewardRepository.addToCalender(requestData);
  }
}
