class Standing {
  final String userName;
  int points;
  int exactScores;
  int correctResults;

  Standing({
    required this.userName,
    required this.points,
    required this.exactScores,
    required this.correctResults,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'points': points,
    'exactScores': exactScores,
    'correctResults': correctResults,
  };
}
