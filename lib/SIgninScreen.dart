import 'package:flutter/material.dart';
import 'package:student_management/loginScreen.dart';
import 'Services/db.dart';
class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purpleAccent, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // App title
                    Text(
                      "Student Management",
                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Create New Account",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Username field
                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person, color: Colors.blue),
                        labelText: "Username",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Password field
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock, color: Colors.blue),
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Register button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          String email =usernameController.text.trim();
                          String Password = passwordController.text.trim();
                          if(email.isEmpty || Password.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fill All The Fields")));
                          }else{
                            bool exists = await StudentData.instance.UserEx(email);
                            if(exists){
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Already Exists ")));
                              return;
                            }
                            try{
                              await StudentData.instance.InsertTeacher(email , Password);
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Registration successful! Please login."))
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
                              
                              
                            }catch(e){
                              debugPrint(e.toString());
                            }
                            
                          }
                          
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Register",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Already have account? Login
                    TextButton(
                      onPressed: () {
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginscreen()));
                      },
                      child: const Text(
                        "Already have an account? Login",
                        style: TextStyle(color: Colors.blue),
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
