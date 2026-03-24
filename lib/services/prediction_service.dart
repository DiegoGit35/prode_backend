import 'package:sqlite3/sqlite3.dart';
import 'package:prode_backend/models/prediction.dart';

class PredictionService {
  final Database db;

  PredictionService(this.db);

  void addPrediction(Prediction prediction) {
    db.execute(
      '''
      INSERT INTO predictions (match_id, user_name, home_score, away_score)
      VALUES (?, ?, ?, ?)
      ON CONFLICT(match_id, user_name)
      DO UPDATE SET
        home_score = excluded.home_score,
        away_score = excluded.away_score
      ''',
      [
        prediction.matchId,
        prediction.userName,
        prediction.homeScore,
        prediction.awayScore,
      ],
    );
  }

  List<Prediction> getAll() {
    final result = db.select('SELECT * FROM predictions');

    return result.map((row) {
      return Prediction(
        matchId: row['match_id'],
        userName: row['user_name'],
        homeScore: row['home_score'],
        awayScore: row['away_score'],
        id: row['id'],
      );
    }).toList();
  }

  List<Prediction> getByMatch(String matchId) {
    final result = db.select('SELECT * FROM predictions WHERE match_id = ?', [
      matchId,
    ]);

    return result.map((row) {
      return Prediction(
        matchId: row['match_id'],
        userName: row['user_name'],
        homeScore: row['home_score'],
        awayScore: row['away_score'],
        id: row['id'],
      );
    }).toList();
  }
}
