import 'dart:io';

import 'package:flutter/material.dart';
import 'package:student_management/Model/Models.dart';
import 'package:student_management/Services/db.dart';
import 'package:student_management/viewStudent.dart';

class Singlestudentview extends StatefulWidget {
  final managerModel manager;

   Singlestudentview({super.key , required this.manager});


   @override
  State<Singlestudentview> createState() => _SinglestudentviewState();
}

class _SinglestudentviewState extends State<Singlestudentview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student Information",
          style: TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        actions: [
          InkWell(
            onTap: (){
              showDialog(context: context, builder: (context) {
                return AlertDialog(
                  title:  Text("Delete ${widget.manager.name} ?"),
                  content: Text("Deleting ${widget.manager.name} then you cant recover his data again"),
                  actions: [
                    ElevatedButton(
                      onPressed: () async {
                        await StudentData.instance.DeleteSingleStu(widget.manager.id.toString());

                        Navigator.of(context).pop(); // close AlertDialog
                        Navigator.of(context).pop(); // pop SingleStudentView

                        // push Viewstudent fresh
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Viewstudent()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        "Delete",
                        style: TextStyle(color: Colors.white),
                      ),
                    )


                  ],
                );
              });
            },
              child: Icon(
                Icons.delete ,
                color: Colors.white,
                size: 28,)
          ),

        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(16),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 6,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Image
                    Container(
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(80),
                        border: Border.all(color: Colors.blueAccent, width: 3),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(80),
                        child: Image.file(
                          File(widget.manager.imagePath!),
                        )
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Info Texts
                    Text("Name : ${widget.manager.name}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Class : ${widget.manager.clas}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Div :${widget.manager.div}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Age :${widget.manager.age}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Parents Name : ${widget.manager.parentsName}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Parents Phone No : ${widget.manager.parentsPhone}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const SizedBox(height: 12),
                    Text("Address : ${widget.manager.address}",
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
