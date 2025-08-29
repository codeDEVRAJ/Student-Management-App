import 'package:flutter/material.dart';

class Settingpage extends StatefulWidget {
  const Settingpage({super.key});

  @override
  State<Settingpage> createState() => _SettingpageState();
}

class _SettingpageState extends State<Settingpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: TextStyle(
              color: Colors.blue, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.blue),
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.grey, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  offset: Offset(4, 6),
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 10,
                )
              ],
            ),
            child: Column(
              children: [
                // 🔹 Delete All Data
                InkWell(
                  onTap: (){
                    showDialog(context: context, builder: (context){
                      return AlertDialog(
                        title: Text("Delete Confirmation"),
                        content: Text("Do you Really want to DELETE  all data , this data will never be return"),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                          }, child: Text("Delete"))
                        ],
                      );
                    });
                  },
                  child: Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Card(
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 12),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Delete All Data",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Spacer(),
                          Container(
                            margin: EdgeInsets.only(right: 12),
                            alignment: Alignment.center,
                            child: Icon(Icons.delete,
                                color: Colors.red, size: 28),
                          )
                        ],
                      ),
                    ),
                  ),
                ),

                // 🔹 Version
                Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Version"),
                            content: Text("1.0.0"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Card(
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 12),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Version",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Spacer(),
                          Container(
                            margin: EdgeInsets.only(right: 12),
                            alignment: Alignment.center,
                            child: Icon(Icons.info_outline,
                                color: Colors.black, size: 28),
                          )
                        ],
                      ),
                    ),
                  ),
                ),

                Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Developer Information"),
                            content: Text("Devraj Honmane | contact : 8779109603"),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Card(
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 12),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Developer Information",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Spacer(),
                          Container(
                            margin: EdgeInsets.only(right: 12),
                            alignment: Alignment.center,
                            child: Icon(Icons.developer_board,
                                color: Colors.black, size: 28),
                          )
                        ],
                      ),
                    ),
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}
