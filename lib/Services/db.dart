import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:student_management/Model/Models.dart';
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
    return await openDatabase(path, version: 2 , onCreate: _createDB , onUpgrade:  _onUpgrade);
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add the missing imagePath column
      await db.execute(
          'ALTER TABLE students ADD COLUMN imagePath TEXT NOT NULL DEFAULT ""');
    }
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
    gender TEXT NOT NULL,  // ← Changed from BOOLEAN to TEXT
    address TEXT NOT NULL,
    parentsName TEXT NOT NULL,
    parentsPhone TEXT NOT NULL,  // ← Changed from INTEGER to TEXT
    imagePath TEXT NOT NULL  // ← Added missing column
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
    final map = db!.insert(dataImpName.tableName, students);
    return map.toString();

  }
  Future<List<Map<String, Object?>>> ReadStudents() async{
    final db = await instance.database;
   return await db.query(dataImpName.tableName , orderBy: "${dataImpName.name} ASC");
  }
  Future<managerModel?> ReadSingleStudent(String id) async{
    final db  = await instance.database;
    final map =  await db!.query(dataImpName.tableName , columns: dataImpName.values , where: "${dataImpName.id } = ?" , whereArgs: [id] );
    if(map.isNotEmpty){
      return managerModel.fromJson(map.first);

    }else{
      return null;
    }
  }


  Future<managerModel?> DeleteSingleStu(String id) async{
    final db = await instance.database;
  await db!.delete(dataImpName.tableName ,  where : "${dataImpName.id} = ?" , whereArgs: [id]

  );
  }


}
