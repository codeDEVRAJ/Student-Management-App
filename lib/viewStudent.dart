import 'package:flutter/material.dart';
import 'package:student_management/SingleStudentview.dart';

class Viewstudent extends StatefulWidget {
  const Viewstudent({super.key});

  @override
  State<Viewstudent> createState() => _ViewstudentState();
}

class _ViewstudentState extends State<Viewstudent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All Students", style: TextStyle(color: Colors.blue, fontSize: 22, fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(color: Colors.grey),
          // Use ListView directly instead of SingleChildScrollView + Column + ListView.builder
          child: ListView.builder(
              itemCount: 10,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Singlestudentview()));
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)
                    ),
                    elevation: 5,
                    child: Container(
                      height: 100,
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)
                      ),
                      // Remove the fixed height constraint and let ListTile determine its own size
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            "https://avatars.githubusercontent.com/u/179241309?v=4",
                            fit: BoxFit.cover,
                            height: 60, // Reduced height
                            width: 60,
                          ),
                        ),
                        title: Text("Devraj Honmane", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                        subtitle: Text("Roll No : 45 | Div : A | Contact No: 8779109603 " , style: TextStyle(color: Colors.grey , fontSize: 20 , fontWeight: FontWeight.bold),),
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