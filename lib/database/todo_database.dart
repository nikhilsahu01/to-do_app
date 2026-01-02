import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TodoDatabase {
  static final TodoDatabase instance = TodoDatabase._init();

  static Database? _database;
  
  TodoDatabase._init();

  Future<Database> get database async{
    if(_database != null) return _database!;

    _database = await _initDB('todo.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
        onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async{
    await db.execute(''' 
    CREATE TABLE todos(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    isDone INTEGER NOT NULL
    )
    ''');
  }

  //insert
  Future<void> insertTask(String title, bool isDone) async{
    final db = await instance.database;

    await db.insert('todos',{
      'title': title,
      'isDone': isDone ? 1 : 0,
    });
  }

  Future<void> updateTaskStatus(int id, int isDone) async {
    final db = await instance.database;

    await db.update(
      'todos',
      {'isDone': isDone},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  //read
  Future<List<Map<String, dynamic>>> getTask() async{
    final db = await instance.database;

   return await db.query('todos');
  }

  Future<void> deleteTask(int id) async{
    final db = await instance.database;

    await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }

}
