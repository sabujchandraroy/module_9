import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart'as p;

class TaskDatabase { 
 static Database? _db;
  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    }
    _db = await openDatabase(
      p.join(await getDatabasesPath(), 'tasks.db'),
      onCreate: (db, version) async {
        return db.execute(
          'CREATE TABLE tasks(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT,isDone INTEGER)',
        );
      },
      version: 2,
      );
    return _db!;
  }
  Future<int> insertTask(Map<String, dynamic> task) async {
    final dbClient = await db;
    return await dbClient.insert('tasks', task);
  }
}                                         