import 'package:flutter/material.dart';
import 'package:student_management/Addstudent.dart';
import 'package:student_management/Model/Models.dart';
import 'package:student_management/PresentyCard.dart';
import 'package:student_management/ProfilePage.dart';
import 'package:student_management/ReportsPage.dart';
import 'package:student_management/Services/db.dart';
import 'package:student_management/loginScreen.dart';
import 'package:student_management/settingPage.dart';
import 'package:student_management/viewStudent.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int presentCount = 0;
  int absentCount = 0;
  List<int> presentIds = [];
  List<int> absentIds = [];
  int _totalStudents = 0;
  bool _isLoading = true;

  Future<void> getTotalStudent() async {
    try {
      final students = await StudentData.instance.ReadStudents();
      setState(() {
        _totalStudents = students.length;
        _isLoading = false;
      });
    } catch (e) {
      print("Error getting total students: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getTotalStudent();
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('email');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Loginscreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Student Management System",
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Profilepage()));
            },
            child: Container(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.person, color: Colors.white, size: 22),
            ),
          )
        ],
        backgroundColor: Colors.purpleAccent,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: getTotalStudent,
          child: SingleChildScrollView(
            child: Container(
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Colors.purpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Column(
                      children: [
                        TextField(
                          decoration: InputDecoration(
                            hintText: "Search Student...",
                            prefixIcon: const Icon(Icons.search, color: Colors.purple),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        // Stats Cards Row
                        _isLoading
                            ? Center(child: CircularProgressIndicator())
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () async {
                                // WAIT FOR THE RESULT FROM ATTENDANCE SCREEN
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => Presentycard()),
                                );

                                // UPDATE STATE WITH THE RETURNED DATA
                                if (result != null && mounted) {
                                  setState(() {
                                    presentCount = result['present'] ?? 0;
                                    absentCount = result['absent'] ?? 0;
                                    presentIds = List<int>.from(result['presentIds'] ?? []);
                                    absentIds = List<int>.from(result['absentIds'] ?? []);
                                  });

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Attendance data updated!')),
                                  );
                                }
                              },
                              child: _buildStatCard("Students", _totalStudents.toString(), Icons.group, Colors.blue),
                            ),
                            _buildStatCard("Present", "$presentCount", Icons.check_circle, Colors.green),
                            _buildStatCard("Absent", "$absentCount", Icons.cancel, Colors.red),
                          ],
                        ),
                        const SizedBox(height: 25),

                        /// 🔹 Dashboard Buttons (Grid)
                        GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Addstudent()));
                              },
                              child: _buildDashBoardCard("Add Student", Icons.person_add, Colors.blue),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Viewstudent()));
                              },
                              child: _buildDashBoardCard("View Students", Icons.list, Colors.orange),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Reportspage()));
                              },
                              child: _buildDashBoardCard("Reports", Icons.bar_chart, Colors.green),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Settingpage()));
                              },
                              child: _buildDashBoardCard("Settings", Icons.settings, Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(12),
        width: 100,
        child: Column(
          children: [
            Icon(icon, size: 30, color: color),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashBoardCard(String title, IconData icon, Color color) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: color),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}