import 'package:flutter/material.dart';
import 'package:qwe/login.dart';
import 'package:qwe/iphone.dart';
import 'package:qwe/screen/Botnavi.dart';

import 'bat.dart';
import 'dummy.dart';


class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:
          Text("Menu"),
          shape: RoundedRectangleBorder(
              borderRadius:BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              )
          ),
          backgroundColor: Colors.blue,
          actions: [
            Icon(Icons.home),
          ],
        ),
        body: Column(
            children: [
              ListTile(
                leading:
                Icon(Icons.person),
                title: Text("Attendance report"),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading:
                Icon(Icons.mail),
                title: Text("Mock interview report"),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading:
                Icon(Icons.payment),
                title: Text("Payment report"),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading:
                Icon(Icons.leave_bags_at_home),
                title: Text("Leave request"),
                trailing: Icon(Icons.chevron_right),
              ),
              ElevatedButton(onPressed: (){
                Navigator.push(
                    context, MaterialPageRoute(builder: (context)=> Bot()));
              },
                  child: Text("logout")),

            ],
            ),
        );
    }
}