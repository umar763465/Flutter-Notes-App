import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';
import 'note_model.dart';

class NotesRepository {

  // GET ALL NOTES:
  Future<List<NoteModel>> getAllNotes() async {
    final db = await DBHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query(DBHelper.TABLE_NAME);
    return maps.map((e) => NoteModel.fromMap(e)).toList();
  }

  // INSERT:
  Future<void> addNote(NoteModel note) async {
    final db = await DBHelper.instance.database;

    await db.insert(
      DBHelper.TABLE_NAME,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // DELETE:
  Future<void> deleteNote(int id) async {
    final db = await DBHelper.instance.database;

    await db.delete(
      DBHelper.TABLE_NAME,
      where: "id = ?",
      whereArgs: [id],
    );
  }

  // UPDATE NOTE
Future<void> updateNote(NoteModel note) async {
  final db = await DBHelper.instance.database;

  await db.update(
    DBHelper.TABLE_NAME,
    note.toMap(),
    where: "id = ?",
    whereArgs: [note.id],
  );
}

}

