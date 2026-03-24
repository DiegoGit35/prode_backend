import 'dart:io';
import 'package:sqlite3/sqlite3.dart';

class DatabaseService {
  late final Database db;

  void init() {
    final file = File('data/prode.db');

    db = sqlite3.open(file.path);

    _createTables();
  }

  void _createTables() {
    db.execute('''
      CREATE TABLE IF NOT EXISTS matches (
        id TEXT PRIMARY KEY,
        world_cup_id TEXT NOT NULL,
        date_time TEXT NOT NULL,
        home_team TEXT NOT NULL,
        away_team TEXT NOT NULL,
        home_score INTEGER,
        away_score INTEGER,
        FOREIGN KEY(world_cup_id) REFERENCES world_cups(id)
      );
    ''');

    db.execute('''
      CREATE TABLE IF NOT EXISTS predictions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        match_id TEXT NOT NULL,
        user_name TEXT NOT NULL,
        home_score INTEGER NOT NULL,
        away_score INTEGER NOT NULL,
        UNIQUE(match_id, user_name),
        FOREIGN KEY(match_id) REFERENCES matches(id)
      );
    ''');

    db.execute('''
      CREATE TABLE IF NOT EXISTS world_cups (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        year INTEGER NOT NULL,
        host_country TEXT
      );
    ''');
  }

  void dispose() {
    db.dispose();
  }
}
