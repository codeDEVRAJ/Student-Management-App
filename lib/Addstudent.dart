import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:student_management/Services/db.dart';

class Addstudent extends StatefulWidget {
  const Addstudent({super.key});

  @override
  State<Addstudent> createState() => _AddstudentState();
}

class _AddstudentState extends State<Addstudent> {
  final name = TextEditingController();
  final classes = TextEditingController();
  final RollNo = TextEditingController();
  final Division = TextEditingController();
  final age = TextEditingController();
  final Address = TextEditingController();
  final parentsName = TextEditingController();
  final parentsPhoneNo = TextEditingController();

  File? studentImage;
  final ImagePicker picker = ImagePicker();
  String? gender;

  Future<void> pickerImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        studentImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveStudent() async {
    // Validate required fields
    if (name.text.isEmpty ||
        classes.text.isEmpty ||
        RollNo.text.isEmpty ||
        Division.text.isEmpty ||
        gender == null ||
        studentImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields and select a photo")),
      );
      return;
    }

    try {
      // Prepare student data
      Map<String, String> studentData = {
        'name': name.text.trim(),
        'class': classes.text.trim(),
        'roll_no': RollNo.text.trim(),
        'div': Division.text.trim(),
        'age': age.text.trim(),
        'address': Address.text.trim(),
        'parentsName': parentsName.text.trim(),
        'parentsPhone': parentsPhoneNo.text.trim(),
        'gender': gender!,
        'imagePath': studentImage!.path, // Use the actual file path
      };

      // Insert into database
      await StudentData.instance.InsertStudent(studentData);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Student ${name.text} saved successfully!")),
      );
      Navigator.pop(context);

      // Optionally clear form or navigate back
      // Navigator.pop(context);

    } catch (e) {
      print("Error saving student: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving student: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Enter Student Data",
          style: TextStyle(
              color: Colors.blue, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          
            children: [
              Center(
                child: GestureDetector(
                  onTap: pickerImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey,
                    backgroundImage:
                    studentImage != null ? FileImage(studentImage!) : null,
                    child: studentImage == null
                        ? const Icon(Icons.camera_alt, size: 40, color: Colors.white)
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 24),
          
              // Name field
              const Text("Name",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter student name",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Class field
              const Text("Class",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: classes,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter student class",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Roll Number field
              const Text("Roll No",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: RollNo,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter roll number",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Division field
              const Text("Division",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: Division,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter division",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Age field
              const Text("Age",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: age,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter Age Of Student",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Gender field
              const Text("Gender", style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black)),
              const SizedBox(height: 6),
              RadioListTile<String>(
                title: const Text("Male"),
                value: "Male",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value;
                  });
                },
              ),
              RadioListTile<String>(
                title: const Text("Female"),
                value: "Female",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value;
                  });
                },
              ),
          
              const SizedBox(height: 16),
          
              // Address field
              const Text("Address",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: Address,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Enter Address of Student",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Parents/Guardian Name field
              const Text("Parents/Guardian Name",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: parentsName,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Parents / Guardian Name",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 16),
          
              // Phone No field
              const Text("Phone No",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black)),
              const SizedBox(height: 6),
              TextField(
                controller: parentsPhoneNo,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: "Parents / Guardian phone no",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
          
              const SizedBox(height: 24),
          
              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  onPressed: _saveStudent,
                  child: const Text("Save Student",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}