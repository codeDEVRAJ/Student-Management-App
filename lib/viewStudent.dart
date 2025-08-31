import 'dart:io';

import 'package:flutter/material.dart';
import 'package:student_management/Model/Models.dart';
import 'package:student_management/Services/db.dart';
import 'package:student_management/SingleStudentview.dart';

class Viewstudent extends StatefulWidget {

  Viewstudent({super.key});


  @override
  State<Viewstudent> createState() => _ViewstudentState();
}

class _ViewstudentState extends State<Viewstudent> {
  late List<Map<String , dynamic> > _students =[];
  bool _isLoading = true;


 
  
  Future<void> readData() async{
    try{
     final student =  await StudentData.instance.ReadStudents();
     setState(() {
     _students = student;
     _isLoading = false;
     });
    } catch (e) {
      print("Error loading students: $e");
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading students: $e")),
      );
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All Students", style: TextStyle(color: Colors.blue, fontSize: 22, fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child:Container(
          decoration: const BoxDecoration(color: Colors.grey),
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _students.isEmpty
              ? const Center(
            child: Text(
              "No students found",
              style: TextStyle(fontSize: 18),
            ),
          ) : ListView.builder(
              itemCount: _students.length,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              itemBuilder: (context, index) {
                final student = _students[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Singlestudentview(manager: managerModel.fromJson(student))));
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)
                    ),
                    elevation: 5,
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)
                      ),
                      // Remove the fixed height constraint and let ListTile determine its own size
                      child: ListTile(
                        leading: student['imagePath'] != null
                            ?  ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(student['imagePath']),
                            fit: BoxFit.cover,
                            height: 60, // Reduced height
                            width: 60,
                          ),
                        ): Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.person , color: Colors.white,),
                        ),
                        title: Text(student['name'] ?? 'no Name', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                        subtitle: Text("Class : ${student['class']} | " "Roll No :${student['roll_no']?.toString()?? "Div : ${student['div'] ?? 'N/A'} | Contact No: ${student['parentsPhone']?? 'N/A'} "}"  , style: TextStyle(color: Colors.grey , fontSize: 20 , fontWeight: FontWeight.bold),),
                      ),
                    ),
                  ),
                );
              }
          ),
        ),
      ),
    );
  }
}