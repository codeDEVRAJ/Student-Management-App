import 'package:flutter/material.dart';
class Presentycard extends StatefulWidget {
  const Presentycard({super.key});

  @override
  State<Presentycard> createState() => _PresentycardState();
}
enum Attendance { present, absent }

List<Attendance?> attendList = List.filled(10, null); // for 10 items

class _PresentycardState extends State<Presentycard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:Text("Attendance" ,
          style: TextStyle(color: Colors.blue ,
              fontWeight: FontWeight.bold ,
              fontSize: 22 ),
        ) ,
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            child: InkWell(
              onTap: (){

              },
                child: Icon(Icons.save_outlined , color: Colors.black , size: 28, ) ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 5,
                        child: Container(
                          height: 100,
                          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                "https://avatars.githubusercontent.com/u/179241309?v=4",
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(
                              "Devraj Honmane",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Row(
                              children: [
                                // Present Radio
                                Row(
                                  children: [
                                    Radio<Attendance>(
                                      value: Attendance.present,
                                      groupValue: attendList[index], // use separate value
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
                                      groupValue: attendList[index], // use separate value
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
                          ),
                        ),
                      );
                    }
                )
              ],
            ),

          ),
        ),
      ),
    );
  }
}
