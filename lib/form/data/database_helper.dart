import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DatabaseHelper {
  static Database? _db;

  static Future<void> initDatabaseFactory() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
  }

  static Future<Database> getDB() async {
    if (_db != null) {
      return _db!;
    }
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    await initDatabaseFactory();

    String databasePath;
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      
      final dbFolder = Directory.current.path;
      databasePath = join(dbFolder, "person.db");
    } else {
     
      databasePath = join(await getDatabasesPath(), "person.db");
    }

    if (kDebugMode) {
      print('Database path: $databasePath');
    }

    return await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE persons(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT,
            phone TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await getDB();
    return await db.insert(table, data);
  }

  static Future<int> delete(String table, int id) async {
    final db = await getDB();
    return await db.delete(table, where: "id=?", whereArgs: [id]);
  }

  static Future<int> update(
    String table,
    Map<String, dynamic> data,
    int id,
  ) async {
    final db = await getDB();
    return await db.update(table, data, where: "id=?", whereArgs: [id]);
  }
}
