import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqlDatabas {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initaiDb();
      return _db;
    } else {
      return _db;
    }
  }

  Future<Database> initaiDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'Not.db');

    Database myDb = await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );

    return myDb;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        note TEXT NOT NULL
      )
    ''');
  }

  readData() async {
    Database? mydb = await db;
    List<Map<String, dynamic>> response = await mydb!.rawQuery('SELECT * FROM notes');
    return response;
  }

  insertData(String note) async {
    Database? mydb = await db;

    int response = await mydb!.rawInsert('INSERT INTO notes (note) VALUES (?)', [note]);
    return response;
  }

  updateData(int id, String note) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(
        'UPDATE notes SET note = ? WHERE id = ?', [note, id]);
    return response;
  }

  deleateData(int id) async {
    Database? mydb = await db;

    int response = await mydb!.rawDelete('DELETE FROM notes WHERE id = ?', [id]);
    return response;
  }
}