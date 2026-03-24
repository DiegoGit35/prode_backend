import 'package:sqlite3/sqlite3.dart';
import '../models/world_cup.dart';

class WorldCupService {
  final Database db;

  WorldCupService(this.db);

  void addWorldCup(WorldCup worldCup) {
    db.execute(
      '''
    INSERT INTO world_cups (id, name, year, host_country)
    VALUES (?, ?, ?, ?)
    ''',
      [worldCup.id, worldCup.name, worldCup.year, worldCup.hostCountry],
    );
  }

  List<WorldCup> getAll() {
    final ResultSet result = db.select(
      'SELECT id, name, year, host_country FROM world_cups ORDER BY year DESC',
    );

    return result.map((row) => WorldCup.fromMap(row)).toList();
  }

  WorldCup? getById(String id) {
    final ResultSet result = db.select(
      'SELECT id, name, year, host_country FROM world_cups WHERE id = ?',
      [id],
    );

    if (result.isEmpty) return null;

    return WorldCup.fromMap(result.first);
  }
}
