import 'package:flutter/material.dart';

import 'botnavi.dart';
class mnb extends StatefulWidget {
  const mnb({super.key});

  @override
  State<mnb> createState() => _mnbState();
}

class _mnbState extends State<mnb> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: 
          Text("MENU"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20)

          )

        ),
        backgroundColor: Colors.red,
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
              Icon(Icons.telegram_sharp),
            title: Text("Mock Interview report"),
            trailing: Icon(Icons.chevron_right

            )
          ),
          ListTile(
            leading: 
              Icon(Icons.attach_money),
            title: Text("Payment Report"),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            leading: 
              Icon(Icons.ac_unit),
            title: Text("All student project url"),
            trailing: Icon(Icons.chevron_right),
            
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(
                context, MaterialPageRoute(builder: (context)=>cvb()));


          }, child: Text("logout"), ),



        ],
      ),

      
    );
  }
}
