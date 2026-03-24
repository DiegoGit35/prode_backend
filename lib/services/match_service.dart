import 'package:sqlite3/sqlite3.dart';
import 'package:prode_backend/models/match.dart';

class MatchService {
  final Database db;

  MatchService(this.db);

  void addMatch({
    required String id,
    required String worldCupId,
    required String dateTime,
    required String homeTeam,
    required String awayTeam,
  }) {
    db.execute(
      '''
    INSERT INTO matches (id, world_cup_id, date_time, home_team, away_team)
    VALUES (?, ?, ?, ?, ?)
    ''',
      [id, worldCupId, dateTime, homeTeam, awayTeam],
    );
  }

  List<Match> getMatchesByWorldCup(String worldCupId) {
    final result = db.select(
      '''
    SELECT id, world_cup_id, date_time, home_team, away_team, home_score, away_score
    FROM matches
    WHERE world_cup_id = ?
    ORDER BY date_time
    ''',
      [worldCupId],
    );

    return result.map((row) => Match.fromMap(row)).toList();
  }

  List<Match> getAll() {
    final ResultSet result = db.select(
      'SELECT * FROM matches ORDER BY date_time',
    );

    return result.map((row) {
      return Match(
        id: row['id'],
        worldCupId: row['world_cup_id'],
        dateTime: DateTime.parse(row['date_time']),
        homeTeam: row['home_team'],
        awayTeam: row['away_team'],
        homeScore: row['home_score'],
        awayScore: row['away_score'],
      );
    }).toList();
  }

  List<Match> getResults() {
    final result = db.select('''
    SELECT * FROM matches
    WHERE home_score IS NOT NULL
      AND away_score IS NOT NULL
    ORDER BY date_time
  ''');

    return result.map((row) {
      return Match(
        id: row['id'],
        worldCupId: row['world_cup_id'],
        dateTime: DateTime.parse(row['date_time']),
        homeTeam: row['home_team'],
        awayTeam: row['away_team'],
        homeScore: row['home_score'],
        awayScore: row['away_score'],
      );
    }).toList();
  }

  void updateResult(String matchId, int homeScore, int awayScore) {
    db.execute(
      '''
      UPDATE matches
      SET home_score = ?, away_score = ?
      WHERE id = ?
      ''',
      [homeScore, awayScore, matchId],
    );
  }

  List<Match> getUpcoming() {
    final result = db.select('''
    SELECT * FROM matches
    WHERE home_score IS NULL
      AND away_score IS NULL
    ORDER BY date_time
  ''');

    return result.map((row) {
      return Match(
        id: row['id'],
        worldCupId: row['world_cup_id'],
        dateTime: DateTime.parse(row['date_time']),
        homeTeam: row['home_team'],
        awayTeam: row['away_team'],
        homeScore: row['home_score'],
        awayScore: row['away_score'],
      );
    }).toList();
  }
}
