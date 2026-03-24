class Prediction {
  final int? id;
  final String matchId;
  final String userName;
  final int homeScore;
  final int awayScore;

  Prediction({
    this.id,
    required this.matchId,
    required this.userName,
    required this.homeScore,
    required this.awayScore,
  });
  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      id: json['id'],
      matchId: json['match_id'] ?? json['matchId'],
      userName: json['user_name'] ?? json['userName'],
      homeScore: json['home_score'] ?? json['homeScore'],
      awayScore: json['away_score'] ?? json['awayScore'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchId': matchId,
      'userName': userName,
      'homeScore': homeScore,
      'awayScore': awayScore,
    };
  }
}
