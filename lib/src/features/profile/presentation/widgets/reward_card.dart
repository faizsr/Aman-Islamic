import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/profile/data/models/reward_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RewardCard extends StatelessWidget {
  const RewardCard({
    super.key,
    required this.reward,
  });

  final RewardDataModel reward;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getText(),
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontFamily: sfPro),
              ),
              vSpace4,
              Text(
                DateFormat('dd-MM-yyy hh:mm a')
                    .format(reward.createdAt!)
                    .toString(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.color!
                          .withValues(alpha: 0.6),
                    ),
              ),
            ],
          ),
          Spacer(),
          Row(
            children: [
              SizedBox(
                height: 20,
                width: 20,
                child: Image.asset(AppAssets.pointCoin),
              ),
              hSpace4,
              Text(
                '+${reward.point}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          )
        ],
      ),
    );
  }

  String _getText() {
    String text = '';
    switch (reward.action) {
      case 'prayer':
        text = 'Performing prayers on time';
      case 'fasting':
        text = 'Fasting for a day';
      case 'hajj':
        text = 'Performing Hajj';
      case 'hadith':
        text = 'Reading hadith';
      case 'tasbih':
        text = 'Completing 100 dikhr per session';
      case 'quran':
        text = 'Reciting quran for 30 minutes';
      case 'sunnah':
        text = 'Performing sunnah';
      case 'jumah':
        text = 'Attending jummah';
    }
    return text;
  }
}
