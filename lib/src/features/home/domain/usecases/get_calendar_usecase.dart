import 'package:aman_mobile/src/features/home/data/models/reward_calendar_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/reward_repository.dart';

class GetCalendarUsecase {
  final RewardRepository rewardRepository;

  GetCalendarUsecase({required this.rewardRepository});

  Future<List<RewardCalendarModel>> call(DateTime startDate) async {
    return await rewardRepository.getCalendar(startDate);
  }
}
