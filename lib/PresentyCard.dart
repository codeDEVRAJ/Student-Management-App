import 'dart:io';
import 'package:flutter/material.dart';
import 'package:student_management/Services/db.dart';

class Presentycard extends StatefulWidget {
  const Presentycard({super.key});

  @override
  State<Presentycard> createState() => _PresentycardState();
}

enum Attendance { present, absent }

class _PresentycardState extends State<Presentycard> {
  late List<Map<String, dynamic>> _students = [];
  bool _isLoading = true;
  List<Attendance?> attendList = []; // Initialize as empty list

  @override
  void initState() {
    super.initState();
    ReadAllData();
  }

  Future<void> ReadAllData() async {
    try {
      final students = await StudentData.instance.ReadStudents();
      print("Fetched ${students.length} students"); // Debug print

      setState(() {
        _students = students;
        // Initialize attendList with null values for each student
        attendList = List<Attendance?>.filled(_students.length, null);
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Attendance",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            child: InkWell(
              onTap: () {
                // Save attendance functionality
                _saveAttendance();
              },
              child: Icon(Icons.save_outlined, color: Colors.black, size: 28),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(color: Colors.grey.shade200),
          child: _isLoading
              ? Center(child: CircularProgressIndicator(color: Colors.blue))
              : _students.isEmpty
              ? Center(
            child: Text(
              "No students found",
              style: TextStyle(fontSize: 18),
            ),
          )
              : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _students.length,
                  padding: EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final student = _students[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 5,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            // Student Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: student['imagePath'] != null &&
                                  student['imagePath'].isNotEmpty
                                  ? Image.file(
                                File(student['imagePath']),
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 60,
                                    width: 60,
                                    color: Colors.grey,
                                    child: Icon(Icons.person, size: 40),
                                  );
                                },
                              )
                                  : Container(
                                height: 60,
                                width: 60,
                                color: Colors.grey,
                                child: Icon(Icons.person, size: 40),
                              ),
                            ),
                            SizedBox(width: 16),

                            // Student Info and Radio Buttons
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    student['name'] ?? 'No Name',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Class: ${student['class'] ?? 'N/A'}, Roll: ${student['roll_no'] ?? 'N/A'}',
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    children: [
                                      // Present Radio
                                      Row(
                                        children: [
                                          Radio<Attendance>(
                                            value: Attendance.present,
                                            groupValue: attendList[index],
                                            onChanged: (Attendance? value) {
                                              setState(() {
                                                attendList[index] = value;
                                              });
                                            },
                                            activeColor: Colors.green,
                                          ),
                                          Text("Present"),
                                        ],
                                      ),
                                      SizedBox(width: 20),
                                      // Absent Radio
                                      Row(
                                        children: [
                                          Radio<Attendance>(
                                            value: Attendance.absent,
                                            groupValue: attendList[index],
                                            onChanged: (Attendance? value) {
                                              setState(() {
                                                attendList[index] = value;
                                              });
                                            },
                                            activeColor: Colors.red,
                                          ),
                                          Text("Absent"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // In your Presentycard page when saving attendance
  void _saveAttendance() async {
    final now = DateTime.now();
    final date = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    for (int i = 0; i < _students.length; i++) {
      final student = _students[i];
      final attendanceStatus = attendList[i];

      if (attendanceStatus != null) {
        await StudentData.instance.MarkAttendance(
            student['id'],
            date,
            attendanceStatus == Attendance.present ? 'present' : 'absent'
        );
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Attendance saved successfully!')),
    );
  }
}