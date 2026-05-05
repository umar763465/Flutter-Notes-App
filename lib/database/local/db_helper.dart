// ignore_for_file: non_constant_identifier_names
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._getInstance();
  static final DBHelper instance = DBHelper._getInstance();
  static Database? notesDB;

  static final TABLE_NAME = 'notes';
  static final ID_COLUMN = 'id';
  static final TITLE_COLUMN = 'title';
  static final DESCRIPTION_COLUMN = 'description';

  Future<Database> get database async {
    if (notesDB != null) return notesDB!;
    notesDB = await openDB();
    return notesDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, 'notes.db');

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
               create table $TABLE_NAME (
                $ID_COLUMN integer primary key autoincrement,
                $TITLE_COLUMN text not null,
                $DESCRIPTION_COLUMN text) 
                ''');
      },
    );
  }
}
