import 'package:flutter/material.dart';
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
        title: Text("All Students" , style: TextStyle(color: Colors.blue , fontSize: 22 , fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey
            ),
            child: Column(
              children: [
                ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: 8 , horizontal: 10),
                    itemBuilder: (context , index) {
                      return InkWell(
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 12 ,vertical: 10),

                          height: 90,
                          width: 100,
                          decoration: BoxDecoration(

                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16)
                          ),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8 , vertical: 2),
                            child: Column(

                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(

                                  children: [
                                    Image.network("https://avatars.githubusercontent.com/u/179241309?v=4" , width: 60 , height:80 ,),
                                    Text("Devraj Honmane" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold , fontSize: 18),)
                                  ],
                                )

                              ],
                            ),
                          ),
                        ),
                      );

                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
