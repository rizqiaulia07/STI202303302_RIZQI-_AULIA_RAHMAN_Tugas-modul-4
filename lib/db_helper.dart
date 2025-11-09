import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static const _dbName = 'tasks.db';
  static const _dbVersion = 1;
  static const table = 'tasks';

  static Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(path, version: _dbVersion, onCreate: (db, v) async {
      await db.execute('''CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        isCompleted INTEGER NOT NULL DEFAULT 0
      )''');
    });
  }

  static Future<int> insert(Map<String, dynamic> task) async {
    final db = await _open();
    final id = await db.insert(table, task);
    return id;
  }

  static Future<List<Map<String, dynamic>>> getAll({int limit = 50, int offset = 0, String? q}) async {
    final db = await _open();
    String where = '';
    List<dynamic> args = [];
    if (q != null && q.isNotEmpty) {
      where = "WHERE title LIKE ? OR description LIKE ?";
      args = ['%$q%', '%$q%'];
    }
    final sql = 'SELECT * FROM $table $where ORDER BY id DESC LIMIT ? OFFSET ?';
    final res = await db.rawQuery(sql, [...args, limit, offset]);
    return res;
  }

  static Future<int> update(int id, Map<String, dynamic> data) async {
    final db = await _open();
    return db.update(table, data, where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> delete(int id) async {
    final db = await _open();
    return db.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
