import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:task_manager_app/models/task.dart';

/// Repository รับผิดชอบการติดต่อฐานข้อมูล sqflite ทั้งหมด
/// แนวทางเดียวกับ NoteRepository ในใบงานเดิม: insert / getAll / update / delete
class TaskRepository {
  static const _dbName = 'tasks_database.db';
  static const _tableName = 'tasks';

  static Future<Database> _database() async {
    final db = openDatabase(
      join(await getDatabasesPath(), _dbName),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE $_tableName('
          'id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'title TEXT, '
          'description TEXT, '
          'category TEXT, '
          'priority TEXT, '
          'dueDate TEXT, '
          'createdAt TEXT, '
          'isDone INTEGER'
          ')',
        );
      },
      version: 1,
    );
    return db;
  }

  // ----- Create -----
  static Future<int> insert({required Task task}) async {
    final db = await _database();
    return db.insert(
      _tableName,
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ----- Read -----
  static Future<List<Task>> getTasks() async {
    final db = await _database();
    final List<Map<String, dynamic>> maps =
        await db.query(_tableName, orderBy: 'dueDate ASC');
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // ----- Update -----
  static Future<int> update({required Task task}) async {
    final db = await _database();
    return db.update(
      _tableName,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // ----- Delete -----
  static Future<int> delete({required Task task}) async {
    final db = await _database();
    return db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // ----- Toggle done (ใช้ update เดิมภายใน) -----
  static Future<int> toggleDone({required Task task}) async {
    task.isDone = !task.isDone;
    return update(task: task);
  }
}
