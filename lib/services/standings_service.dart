import 'package:prode_backend/models/match.dart';
import 'package:prode_backend/models/prediction.dart';
import 'package:prode_backend/models/standing.dart';

class StandingsService {
  int calculatePoints(Match match, Prediction prediction) {
    if (!match.isFinished) return 0;

    final realHome = match.homeScore!;
    final realAway = match.awayScore!;

    if (realHome == prediction.homeScore && realAway == prediction.awayScore) {
      return 3;
    }

    final realResult = realHome.compareTo(realAway);
    final predResult = prediction.homeScore.compareTo(prediction.awayScore);

    if (realResult == predResult) {
      return 1;
    }

    return 0;
  }

  List<Standing> calculateStandings(
    List<Match> matches,
    List<Prediction> predictions,
  ) {
    final Map<String, Standing> table = {};

    for (final prediction in predictions) {
      final match = matches.firstWhere((m) => m.id == prediction.matchId);

      if (!table.containsKey(prediction.userName)) {
        table[prediction.userName] = Standing(
          userName: prediction.userName,
          points: 0,
          exactScores: 0,
          correctResults: 0,
        );
      }

      final standing = table[prediction.userName]!;

      final realHome = match.homeScore;
      final realAway = match.awayScore;

      if (match.isFinished && realHome != null && realAway != null) {
        if (realHome == prediction.homeScore &&
            realAway == prediction.awayScore) {
          standing.points += 3;
          standing.exactScores += 1;
        } else {
          final realResult = realHome.compareTo(realAway);
          final predResult = prediction.homeScore.compareTo(
            prediction.awayScore,
          );

          if (realResult == predResult) {
            standing.points += 1;
            standing.correctResults += 1;
          }
        }
      }
    }

    final standings = table.values.toList();

    standings.sort((a, b) => b.points.compareTo(a.points));

    return standings;
  }
}
