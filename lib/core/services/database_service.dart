import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../features/tasks/models/task.dart';

class DatabaseService {
  static Database? _db;

  static Future<Database> get database async {
    _db ??= await _init();
    return _db!;
  }

  static Future<Database> _init() async {
    final dbPath = join(await getDatabasesPath(), 'taskflow.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, _) => db.execute('''
        CREATE TABLE tasks (
          id          INTEGER PRIMARY KEY AUTOINCREMENT,
          title       TEXT    NOT NULL,
          description TEXT    NOT NULL DEFAULT '',
          isCompleted INTEGER NOT NULL DEFAULT 0,
          createdAt   TEXT    NOT NULL,
          priority    TEXT    NOT NULL DEFAULT 'medium'
        )
      '''),
    );
  }

  static Future<List<Task>> getTasks() async {
    final db = await database;
    final rows = await db.query('tasks', orderBy: 'createdAt DESC');
    return rows.map(Task.fromMap).toList();
  }

  static Future<int> insertTask(Task task) async {
    final db = await database;
    return db.insert('tasks', task.toMap());
  }

  static Future<void> updateTask(Task task) async {
    final db = await database;
    await db.update('tasks', task.toMap(),
        where: 'id = ?', whereArgs: [task.id]);
  }

  static Future<void> deleteTask(int id) async {
    final db = await database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
