import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class StudentData{
  static final  StudentData instance = StudentData._init();
  static  Database? _database;
  StudentData._init();

  Future<Database> get database async{
    if(_database != null) return _database!;
    _database = await _initializeDB("Students.db");
    return _database!;

  }
  Future<Database> _initializeDB(String filepath) async{
    final dbPath= await getDatabasesPath();
    final path = await join(dbPath , filepath);
    return await openDatabase(path, version: 1 , onCreate: _createDB);
  }

  Future _createDB(Database db , int version) async{
    await db.execute('''
    CREATE TABLE teacher(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    email TEXT NOT NULL, 
    password TEXT NOT NULL
    )
    ''');

    await db.execute('''
    CREATE TABLE students(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL, 
    class TEXT NOT NULL, 
    roll_no INTEGER NOT NULL,
    div TEXT NOT NULL, 
    age INTEGER NOT NULL, 
    gender BOOLEAN NOT NULL,
    address TEXT NOT NULL,
    parentsName TEXT NOT NULL,
    parentsPhone INTEGER NOT NULL
    
    
    )
    ''');

  }

  Future InsertTeacher(String email , String password) async{
    final db= await instance.database;
    return await db!.insert("teacher", {"email" : email , "password"  :password});
  }
  Future<bool> LoginUser(String email, String password) async{
    final db  = await instance.database;
    final result = await db.query("teacher" , where: "email = ? AND password = ?" , whereArgs: [email , password] );
    return result.isNotEmpty;
  }
  Future<bool> UserEx(String email) async{
    final db = await instance.database;
    final results = await db.query("teacher" , where: "email = ?" , whereArgs: [email], );
    return results.isNotEmpty;
  }
  Future<String?> InsertStudent(Map<String , String>students) async{
    final db = await instance.database;
    final map = db!.insert("students", students);
    return map.toString();

  }


}
