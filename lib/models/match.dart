class Match {
  final String id;
  final String worldCupId;
  final DateTime dateTime;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;

  Match({
    required this.id,
    required this.worldCupId,
    required this.dateTime,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
  });

  bool get isFinished => homeScore != null && awayScore != null;

  factory Match.fromMap(Map<String, Object?> map) {
    return Match(
      id: map['id'] as String,
      worldCupId: map['world_cup_id'] as String,
      dateTime: DateTime.parse(map['date_time'] as String),
      homeTeam: map['home_team'] as String,
      awayTeam: map['away_team'] as String,
      homeScore: map['home_score'] as int?,
      awayScore: map['away_score'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'worldCupId': worldCupId,
      'dateTime': dateTime.toIso8601String(),
      'homeTeam': homeTeam,
      'awayTeam': awayTeam,
      'homeScore': homeScore,
      'awayScore': awayScore,
    };
  }
}
