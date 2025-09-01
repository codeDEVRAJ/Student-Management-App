import 'package:flutter/material.dart';
import 'package:student_management/Model/Models.dart';
import 'Services/db.dart';
class Reportspage extends StatefulWidget {
  const Reportspage({super.key});

  @override
  State<Reportspage> createState() => _ReportspageState();
}

class _ReportspageState extends State<Reportspage> {
 int _totalStudents = 1;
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
          onRefresh: getTotalStudent,
          child: SingleChildScrollView(
            child: Padding(

              padding: const EdgeInsets.all(0),
              child:
              Container(
                color: Colors.grey,
                height: MediaQuery.of(context).size.height,

                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 14  ,vertical: 10),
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
                            offset: Offset(4, 6),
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
                                  Icon(Icons.assessment,
                                      size: 32, color: Colors.white),
                                  SizedBox(width: 10),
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
                              Divider(
                                color: Colors.white70,
                                thickness: 1,
                                height: 20,
                              ),
                              SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(Icons.group,
                                      color: Colors.white, size: 28),
                                  SizedBox(width: 10),
                                  Text(
                                    "Total Students :${ _totalStudents.toString()}",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  Icon(Icons.percent , size: 28,color: Colors.white,),
                                  SizedBox(width: 10,),
                                  Text("Average Attendance : 89%" , style:
                                  TextStyle(
                                      color: Colors.white ,
                                      fontSize: 20 ,
                                  fontWeight: FontWeight.w600
                                  ),)
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  Icon(Icons.percent_outlined , color: Colors.green.shade900, size: 28, ),
                                  SizedBox(width: 10,),
                                  Text("Student Above 75% : " ,style: TextStyle(color: Colors.white , fontWeight: FontWeight.w600 , fontSize: 20), ),
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  Icon(Icons.percent_rounded , color: Colors.red , size: 28 , ),
                                  SizedBox(width: 10,),
                                  Text("Students Below 75% :" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w600 , fontSize: 20) )
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 14  ,vertical: 10),
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.green ,
                            Colors.black]
                      ),
                        boxShadow: [BoxShadow(

                          offset: Offset(4, 6),
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 10
                        )]
                      ),
                      child: Card(
                        color: Colors.transparent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(padding : EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                             Row(
                                children: [
                                  Icon(Icons.safety_divider , color: Colors.white, size: 28,),
                                  SizedBox(width: 10,),
                                  Text("Class Wise Attendance" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.bold),),

                                ],
                              ),
                              Divider(color: Colors.white70, thickness: 1, height: 20,),
                              SizedBox(height: 12),
                              Column(
                                children: [
                                  Text("Div A : Average Attendance 50%" ,style: TextStyle(color: Colors.white , fontSize: 20 , fontWeight: FontWeight.w600),),
                                  SizedBox(height: 10,),
                                  Text("Div B : Average Attendance 50%" ,style: TextStyle(color: Colors.white , fontSize: 20 , fontWeight: FontWeight.w600),)


                                ],
                              )
                            ],
                          ),
                        ),
                      ),

                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 14  ,vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                            colors: [
                              Colors.yellowAccent,
                              Colors.white
                        ] ,
                        begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                        ),
                        boxShadow: [BoxShadow(
                          offset: Offset(4, 6),
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 10,
                        )]
                      ),
                      child: Card(
                        elevation: 5,
                        color: Colors.transparent,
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
                                  Icon(Icons.align_vertical_bottom , color: Colors.white , size: 28 , ),
                                  SizedBox(width: 10,),
                                  Text("Top 3 Students" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 22),),

                                ],
                              ),
                              Divider(height: 20 , color: Colors.white70, thickness: 1,),
                              SizedBox(height: 10,),

                              Column(
                                children: [
                                  Text("1 . Devraj Honmane" ,  style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),),
                                  SizedBox(height: 20,),
                                  Text("2 . Devraj Honmane" ,  style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),),
                                  SizedBox(height: 20,),
                                  Text("3 . Devraj Honmane" ,  style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),),
                                ],

                              )
                            ],
                          ),
                        ),
                      ),
                    ),

                    Container(

                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 12 , vertical: 10),
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(colors:[
                          Colors.grey ,
                          Colors.white
                        ] ,
                       begin: Alignment.topLeft,
                       end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(4, 6),
                          color: Colors.blue.withOpacity(0.3),
                            blurRadius: 10

                          )
                        ],
                      ),
                      child: Card(
                        elevation: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SizedBox(width: 5,),
                                Text("Export : " , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold , fontSize: 22) ,),

                                Spacer(),
                                ElevatedButton(onPressed: (){

                                }, child:Text("Download" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.normal , fontSize: 18), ) , style: ElevatedButton.styleFrom(backgroundColor: Colors.black),) ,
                              ],
                            )
                          ],
                        ),
                      ),

                    )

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
