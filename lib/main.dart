import 'package:flutter/material.dart';
import 'package:student_management/SIgninScreen.dart';
import 'package:student_management/Services/db.dart';
import 'package:student_management/loginScreen.dart';
import 'package:student_management/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database
  try {
    await StudentData.instance.database;
    print("Database initialized successfully");
  } catch (e) {
    print("Database initialization failed: $e");
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FutureBuilder(
        future: _checkLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else {
            return snapshot.data ?? SigninScreen();
          }
        },
      ),
    );
  }

  Future<Widget?> _checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final email = prefs.getString('email');

      if (email != null && email.isNotEmpty) {
        // User is logged in, go to home page
        return Home();
      } else {
        // User is not logged in, go to login screen
        return Loginscreen();
      }
    } catch (e) {
      print("Error checking login status: $e");
      return Loginscreen(); // Fallback to login screen on error
    }
  }
}