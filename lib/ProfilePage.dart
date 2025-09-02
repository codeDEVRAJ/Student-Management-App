import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'Services/db.dart';
import 'package:student_management/Model/TeacherModule.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  teaModule? _teacher;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTeacherProfile();
  }

  File? TeacherImage;
  final ImagePicker picker = ImagePicker();

  Future<void> pickerImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        TeacherImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _loadTeacherProfile() async {
    try {
      // Simply get the first/only teacher from database
      final teacher = await StudentData.instance.GetCurrentTeacher();

      setState(() {
        _teacher = teacher;
        _isLoading = false;
      });
    } catch (e) {
      print("Error loading teacher profile: $e");
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading profile: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 1,
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : _teacher == null
            ? Center(child: Text('No profile found'))
            : SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                // Profile Avatar
                Center(
                  child: GestureDetector(
                    onTap: pickerImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey,
                      backgroundImage:
                      TeacherImage != null ? FileImage( TeacherImage!) : null,
                      child:  TeacherImage == null
                          ? const Icon(Icons.camera_alt, size: 40, color: Colors.white)
                          : null,
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Profile Info
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildProfileItem("Email", _teacher!.email ?? "Not set"),
                        Divider(),
                        _buildProfileItem("User ID", _teacher!.id?.toString() ?? "N/A"),
                        Divider(),
                        _buildProfileItem("Photo Path",
                            TeacherImage != null
                                ? "Photo set"
                                : "No photo"),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Edit Profile Button
                ElevatedButton(
                  onPressed: () {
                    _editProfile();
                  },
                  child: Text('Edit My Profile'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem(String label, String value) {
    return Row(
      children: [
        Text(
          "$label: ",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  void _editProfile() {
    // Add edit profile functionality here
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit Profile"),
        content: Text("Profile editing feature will be added here"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }
}