import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:student_management/Model/Models.dart';
import 'package:student_management/Model/TeacherModule.dart';

class StudentData {
  static final StudentData instance = StudentData._init();
  static Database? _database;
  StudentData._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDB("Students.db");
    return _database!;
  }

  Future<Database> _initializeDB(String filepath) async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, filepath);
      return await openDatabase(
          path,
          version: 4, // Increased version for new table
          onCreate: _createDB,
          onUpgrade: _onUpgrade
      );
    } catch (e) {
      print("Database initialization error: $e");
      rethrow;
    }
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 4) {
      // Create attendance table when upgrading
      await db.execute('''
        ALTER TABLE teacher ADD COLUMN photoTea TEXT NOT NULL DEFAULT 
      ''');
    }
  }

  Future _createDB(Database db, int version) async {
    try {
      // Teacher table
      await db.execute('''
        CREATE TABLE teacher(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          email TEXT NOT NULL UNIQUE, 
          password TEXT NOT NULL,
          photoTea TEXT NOT NULL DEFAULT ""
        )
      ''');

      // Students table
      await db.execute('''
        CREATE TABLE students(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL, 
          class TEXT NOT NULL, 
          roll_no INTEGER NOT NULL,
          div TEXT NOT NULL, 
          age INTEGER NOT NULL, 
          gender TEXT NOT NULL,
          address TEXT NOT NULL,
          parentsName TEXT NOT NULL,
          parentsPhone TEXT NOT NULL,
          imagePath TEXT NOT NULL DEFAULT ""
        )
      ''');

      // Attendance table
      await db.execute('''
        CREATE TABLE attendance(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          student_id INTEGER NOT NULL,
          date TEXT NOT NULL,
          status TEXT NOT NULL,
          FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE CASCADE
        )
      ''');

    } catch (e) {
      print("Database creation error: $e");
      rethrow;
    }
  }

  // MARK: - Teacher Methods
  Future<bool> LoginUser(String email, String password) async {
    try {
      final db = await instance.database;
      final result = await db.query(
          teacherImpName.tableName,
          where: "${teacherImpName.email} = ? AND ${teacherImpName.password} = ?",
          whereArgs: [email, password]
      );
      return result.isNotEmpty;
    } catch (e) {
      print("Login query error: $e");
      rethrow;
    }
  }
  // Add this method to get the first teacher (since there's only one)
  Future<teaModule?> GetCurrentTeacher() async {
    try {
      final db = await instance.database;
      final results = await db.query(teacherImpName.tableName);

      if (results.isNotEmpty) {
        return teaModule.fromJson(results.first); // Get the first teacher
      }
      return null;
    } catch (e) {
      print("Error getting current teacher: $e");
      rethrow;
    }
  }
  Future InsertTeacher(String email, String password) async {
    try {
      final db = await instance.database;
      return await db.insert("teacher", {
        "email": email,
        "password": password
      });
    } catch (e) {
      print("Insert teacher error: $e");
      rethrow;
    }
  }

  Future<bool> UserEx(String email) async {
    try {
      final db = await instance.database;
      final results = await db.query(
          "teacher",
          where: "email = ?",
          whereArgs: [email]
      );
      return results.isNotEmpty;
    } catch (e) {
      print("User existence check error: $e");
      rethrow;
    }
  }

  // MARK: - Student Methods
  Future<int> InsertStudent(Map<String, dynamic> student) async {
    try {
      final db = await instance.database;
      return await db.insert(dataImpName.tableName, student);
    } catch (e) {
      print("Insert student error: $e");
      rethrow;
    }
  }

  Future<List<Map<String, Object?>>> ReadStudents() async {
    try {
      final db = await instance.database;
      return await db.query(dataImpName.tableName, orderBy: "${dataImpName.name} ASC");
    } catch (e) {
      print("Read students error: $e");
      rethrow;
    }
  }

  Future<Map<String, Object?>?> ReadSingleStudent(int id) async {
    try {
      final db = await instance.database;
      final result = await db.query(
          dataImpName.tableName,
          where: "${dataImpName.id} = ?",
          whereArgs: [id]
      );
      return result.isNotEmpty ? result.first : null;
    } catch (e) {
      print("Read single student error: $e");
      rethrow;
    }
  }

  Future<int> DeleteSingleStu(String id) async {
    try {
      final db = await instance.database;
      return await db.delete(
          dataImpName.tableName,
          where: "${dataImpName.id} = ?",
          whereArgs: [id]
      );
    } catch (e) {
      print("Delete student error: $e");
      rethrow;
    }
  }

  // MARK: - Attendance Methods
  Future<int> MarkAttendance(int studentId, String date, String status) async {
    try {
      final db = await instance.database;

      // Check if attendance already exists for this student on this date
      final existing = await db.query(
          "attendance",
          where: "student_id = ? AND date = ?",
          whereArgs: [studentId, date]
      );

      if (existing.isNotEmpty) {
        // Update existing attendance
        return await db.update(
            "attendance",
            {"status": status},
            where: "student_id = ? AND date = ?",
            whereArgs: [studentId, date]
        );
      } else {
        // Insert new attendance
        return await db.insert("attendance", {
          "student_id": studentId,
          "date": date,
          "status": status
        });
      }
    } catch (e) {
      print("Mark attendance error: $e");
      rethrow;
    }
  }
  //
  // Future<List<Map<String, Object?>>> GetAttendanceByDate(String date) async {
  //   try {
  //     final db = await instance.database;
  //     return await db.rawQuery('''
  //       SELECT s.*, a.status
  //       FROM students s
  //       LEFT JOIN attendance a ON s.id = a.student_id AND a.date = ?
  //       ORDER BY s.name ASC
  //     ''', [date]);
  //   } catch (e) {
  //     print("Get attendance by date error: $e");
  //     rethrow;
  //   }
  // }
  //
  // Future<List<Map<String, Object?>>> GetStudentAttendanceReport(int studentId) async {
  //   try {
  //     final db = await instance.database;
  //     return await db.query(
  //         "attendance",
  //         where: "student_id = ?",
  //         whereArgs: [studentId],
  //         orderBy: "date DESC"
  //     );
  //   } catch (e) {
  //     print("Get student attendance report error: $e");
  //     rethrow;
  //   }
  // }
  //
  // Future<List<Map<String, Object?>>> GetClassAttendanceReport(String className, String date) async {
  //   try {
  //     final db = await instance.database;
  //     return await db.rawQuery('''
  //       SELECT s.*, a.status
  //       FROM students s
  //       LEFT JOIN attendance a ON s.id = a.student_id AND a.date = ?
  //       WHERE s.class = ?
  //       ORDER BY s.roll_no ASC
  //     ''', [date, className]);
  //   } catch (e) {
  //     print("Get class attendance report error: $e");
  //     rethrow;
  //   }
  // }
}