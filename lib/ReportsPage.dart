import 'dart:io';
import 'package:flutter/material.dart';
import 'package:student_management/Model/Models.dart';
import 'package:student_management/Services/db.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:permission_handler/permission_handler.dart';

class Reportspage extends StatefulWidget {
  const Reportspage({super.key});

  @override
  State<Reportspage> createState() => _ReportspageState();
}

class _ReportspageState extends State<Reportspage> {
  int _totalStudents = 0;
  double acgPerc = 0.0;
  int presntStudent = 0;
  int absentStudent = 0;
  Map<String, double> classAttendances = {};
  bool _isLoading = true;
  final List<int> classes = [10, 9, 8, 7];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final students = await StudentData.instance.ReadStudents();
      final avgAttendance = await StudentData.instance.averageAttendance();
      final presentCount = await StudentData.instance.studentPresentToday(
          DateTime.now().toString().split(' ')[0]);
      final absentCount = await StudentData.instance.StudentAbsentToday(
          DateTime.now().toString().split(' ')[0]);

      Map<String, double> tempClassAttendances = {};
      for (var cls in classes) {
        final attendance = await StudentData.instance.studentClassWise(
            cls.toString(), DateTime.now().toString().split(' ')[0]);
        tempClassAttendances[cls.toString()] = attendance;
      }

      setState(() {
        _totalStudents = students.length;
        acgPerc = avgAttendance;
        presntStudent = presentCount;
        absentStudent = absentCount;
        classAttendances = tempClassAttendances;
        _isLoading = false;
      });
    } catch (e) {
      print("Error loading data: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading data: $e")),
      );
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
      return false;
    }
    return true; // iOS doesn't require explicit storage permission
  }

  Future<void> _exportToPdf() async {
    try {
      // Request storage permission
      bool hasPermission = await _requestStoragePermission();
      if (!hasPermission) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Storage permission denied")),
        );
        return;
      }

      // Create PDF document
      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Attendance Report - ${DateTime.now().toString().split(' ')[0]}',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Text(
                  'Overall Class Summary',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Divider(),
                pw.SizedBox(height: 10),
                pw.Text('Total Students: $_totalStudents', style: pw.TextStyle(fontSize: 14)),
                pw.Text('Average Attendance: ${acgPerc.toStringAsFixed(2)}%', style: pw.TextStyle(fontSize: 14)),
                pw.Text('Students Present Today: $presntStudent', style: pw.TextStyle(fontSize: 14)),
                pw.Text('Students Absent Today: $absentStudent', style: pw.TextStyle(fontSize: 14)),
                pw.SizedBox(height: 20),
                pw.Text(
                  'Class Wise Attendance',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Divider(),
                pw.SizedBox(height: 10),
                ...classAttendances.entries.map((entry) {
                  return pw.Text(
                    'Class ${entry.key}: ${entry.value.toStringAsFixed(2)}%',
                    style: pw.TextStyle(fontSize: 14),
                  );
                }).toList(),
              ],
            );
          },
        ),
      );

      // Get the directory to save the file
      final directory = await getExternalStorageDirectory();
      if (directory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Unable to access storage")),
        );
        return;
      }

      // Create file path
      final fileName = 'Attendance_Report_${DateTime.now().toString().split(' ')[0]}.pdf';
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);

      // Write PDF to file
      await file.writeAsBytes(await pdf.save());

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Report exported to $filePath")),
      );

      // Optionally share or print the PDF
      await Printing.sharePdf(bytes: await pdf.save(), filename: fileName);
    } catch (e) {
      print("Error exporting PDF: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error exporting report: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Report",
          style: TextStyle(
            color: Colors.blue[700],
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.blue[700]),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(0),
              child: Container(
                height: MediaQuery.of(context).size.height,
                color: Colors.grey,
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade400, Colors.blue.shade700],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(4, 6),
                          ),
                        ],
                      ),
                      child: Card(
                        color: Colors.transparent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.assessment, size: 32, color: Colors.white),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Overall Class Summary",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(
                                color: Colors.white70,
                                thickness: 1,
                                height: 20,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(Icons.group, color: Colors.white, size: 28),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Total Students: $_totalStudents",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.percent, size: 28, color: Colors.white),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Average Attendance: ${acgPerc.toStringAsFixed(2)}%",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.percent_outlined, color: Colors.green.shade900, size: 28),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Students Present Today: $presntStudent",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.percent_rounded, color: Colors.red, size: 28),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Students Absent Today: $absentStudent",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.green, Colors.black],
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(4, 6),
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Card(
                        color: Colors.transparent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.safety_divider, color: Colors.white, size: 28),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Class Wise Attendance",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(color: Colors.white70, thickness: 1, height: 20),
                              const SizedBox(height: 12),
                              Column(
                                children: classAttendances.entries.map((entry) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      "Class ${entry.key}: ${entry.value.toStringAsFixed(2)}%",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Colors.grey, Colors.white],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(4, 6),
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Card(
                        elevation: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const SizedBox(width: 5),
                                Text(
                                  "Export: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22,
                                  ),
                                ),
                                const Spacer(),
                                ElevatedButton(
                                  onPressed: _exportToPdf, // Call export function
                                  child: Text(
                                    "Download PDF",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.normal,
                                      fontSize: 18,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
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