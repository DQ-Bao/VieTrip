import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

final dbHelperProvider = Provider<DatabaseHelper>((ref) {
  final helper = DatabaseHelper.instance;
  ref.onDispose(() => helper.close());
  return helper;
});

class DatabaseHelper {
  DatabaseHelper._ctor();
  static final instance = DatabaseHelper._ctor();
  static const _dbName = "app.db";
  static const _dbVersion = 1;

  late final Future<Database> database = _initDb();

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: onDatabaseDowngradeDelete,
    );
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    await db.execute("""
    create table trips (
        id integer primary key autoincrement,
        title text not null,
        summary text,
        start_date text not null,
        end_date text,
        thumbnail text,
        visibility text not null default 'public',
        created_at text not null,
        modified_at text
    );
    """);
    if (version > 1) {
      await _migrate(db, from: 1, to: version);
    }
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    await _migrate(db, from: oldVersion, to: newVersion);
  }

  Future<void> _migrate(
    Database db, {
    required int from,
    required int to,
  }) async {
    final batch = db.batch();
    await batch.commit(noResult: true);
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
