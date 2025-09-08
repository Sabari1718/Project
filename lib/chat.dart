
import 'package:flutter/material.dart';


class chtall extends StatefulWidget {
  const chtall({super.key});

  @override
  State<chtall> createState() => _chtallState();
}

class _chtallState extends State<chtall> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chats"),
        leading: Icon(Icons.search),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(width: 30,),
                Text("All Chats"),
                SizedBox(width: 30,),
                Text("Favorites"),
                SizedBox(width: 30,),
                Text("Groups"),
                SizedBox(width: 30,),
                Text("Calls")

              ],
            ),
            GestureDetector(
              onTap: (){

              },
              child: Container(
                height: 600,
                width: 400,
                child: ListView.builder(
                    itemCount: 18,
                    itemBuilder: (BuildContext, index){
                      return Container(
                        height: 80,
                        width: 400,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage("assets/img/sabbu.jpg"),
                          ),

                          title: Text("cheeku"),

                          subtitle: Text("Okay"),


                          trailing: Text("11:18 Pm"),


                        ),
                      );
                    }

                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}