class RewardModel {
  final List<RewardDataModel> rewardsForToday;
  final List<RewardDataModel> rewardsForMonth;
  final num totalPointsForToday;
  final num totalPointsForMonth;
  final num totalPointsAllTime;

  RewardModel({
    this.rewardsForToday = const [],
    this.rewardsForMonth = const [],
    this.totalPointsForToday = 0,
    this.totalPointsForMonth = 0,
    this.totalPointsAllTime = 0,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    final rewardsForTodayJson = json['rewardsForToday'] as List;
    final rewardsForMonthJson = json['rewardsForMonth'] as List;

    return RewardModel(
      rewardsForToday:
          rewardsForTodayJson.map((e) => RewardDataModel.fromJson(e)).toList(),
      rewardsForMonth:
          rewardsForMonthJson.map((e) => RewardDataModel.fromJson(e)).toList(),
      totalPointsForToday: json['totalPointsForToday'],
      totalPointsForMonth: json['totalPointsForMonth'],
      totalPointsAllTime: json['totalPointsAllTime'],
    );
  }

  Map<String, dynamic> toJson() => {
        'rewardsForToday': rewardsForToday.map((e) => e.toJson()),
        'rewardsForMonth': rewardsForMonth.map((e) => e.toJson()),
        'totalPointsForToday': totalPointsForToday,
        'totalPointsForMonth': totalPointsForMonth,
        'totalPointsAllTime': totalPointsAllTime,
      };
}

class RewardDataModel {
  final String id;
  final String userId;
  final String action;
  final num point;
  final DateTime? completedDate;
  final DateTime? createdAt;

  RewardDataModel({
    this.id = '',
    this.userId = '',
    this.action = '',
    this.point = 0,
    this.completedDate,
    this.createdAt,
  });

  factory RewardDataModel.fromJson(Map<String, dynamic> json) {
    return RewardDataModel(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      action: json['action'] ?? '',
      point: json['point'] ?? 0,
      completedDate: DateTime.parse(
        json['completedDate'] ?? DateTime.now().toIso8601String(),
      ),
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'userId': userId,
        'action': action,
        'point': point,
        'completedDate': completedDate,
        'createdAt': createdAt,
      };
}
