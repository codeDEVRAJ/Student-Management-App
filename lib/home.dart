import 'package:flutter/material.dart';
import 'package:student_management/Addstudent.dart';
import 'package:student_management/PresentyCard.dart';
import 'package:student_management/ProfilePage.dart';
import 'package:student_management/ReportsPage.dart';
import 'package:student_management/settingPage.dart';
import 'package:student_management/viewStudent.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  FocusNode searchFocus = FocusNode(); // define in your State class

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Student Management System" , style: TextStyle(color: Colors.white , fontSize: 22 , ),),
        actions: [

          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) =>Profilepage()));
            },
            child: Container(
              padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.person , color: Colors.white , size: 22,)),
          )
        ],
        backgroundColor: Colors.purpleAccent,


      ),
    body: SafeArea(
      child: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Colors.white ,
                  Colors.purpleAccent
            ],
            begin: Alignment.topLeft,
              end: Alignment.bottomRight
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 10,),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 12 , vertical: 6),
                child: Column(
                  children: [
                    TextField(
                      focusNode: searchFocus,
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
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Presentycard()));
                            },
                            child: _buildStatCard("Students","120", Icons.group, Colors.blue)),
                        _buildStatCard("Present", "85", Icons.check_circle, Colors.green),
                        _buildStatCard("Absent", "35", Icons.cancel, Colors.red),
        
        
        
                      ],
                    ) ,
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
                          onTap: (){
                            Navigator.push(context , MaterialPageRoute(builder: (context) => Addstudent()));
        
                          },
                            child: _buildDashBoardCard("Add Student", Icons.person_add, Colors.blue )),
                        InkWell(
                          onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Viewstudent()));
                          },
                            child: _buildDashBoardCard("View Students", Icons.list, Colors.orange)),
                        InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Reportspage()));
        
                            },
                            child: _buildDashBoardCard("Reports", Icons.bar_chart, Colors.green)),
                        InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Settingpage()));
        
                            },
                            child: _buildDashBoardCard("Settings", Icons.settings, Colors.grey)),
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



    //     🔹 Home Screen Fields / Components to Include:
    //
    // App Title / Header
    //
    // Example: Student Management System or Welcome Dev-raj 👋
    //
    //     Search Field (Optional but useful)
    //
    // Input: Search by Name / Roll No.
    //
    // Helps to quickly find a student.
    //
    // Summary / Stats (Optional)
    //
    // Total Students: 120
    //
    // Present Today: 85
    //
    // Absent Today: 35
    //
    // Navigation Buttons / Cards (main part):
    //
    // ➕ Add Student
    //
    // 📋 View Students (with Edit/Delete option later)
    //
    // 📊 Reports (attendance, marks, etc.)
    //
    // ⚙️ Settings / Logout
    //
    // Profile Section (Optional)
    //
    // Logged in user’s name/role (Admin/Teacher/Student).

    );
  }

  Widget _buildStatCard(String title , String value , IconData icon , Color color){
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),

      child: Container(
        padding: EdgeInsets.all(12),
        width: 100,
        child: Column(
          children: [
            Icon(icon , size: 30 , color: color,),
            SizedBox(height: 8,),
            Text(value , style: TextStyle(fontSize: 18 , fontWeight: FontWeight.bold),),
            Text(value , style: TextStyle(color: Colors.black54),),
          ],
        ),

      ),
    );
  }

  Widget _buildDashBoardCard(String title , IconData icon  , Color color , ){
    return Card(
      elevation: 6 ,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,  size: 40 , color: color,),
              SizedBox(height: 10,),
              Text(title , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.w600),)

            ],
          ),
        ),
      ),
    );
  }
}
