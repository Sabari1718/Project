import 'package:flutter/material.dart';

class wpi extends StatefulWidget {
  const wpi({super.key});

  @override
  State<wpi> createState() => _chtallState();
}

class _chtallState extends State<wpi> {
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
                SizedBox(width: 30),
                Text("All Chats"),
                SizedBox(width: 30),
                Text("Favorites"),
                SizedBox(width: 30),
                Text("Groups"),
                SizedBox(width: 30),
                Text("Calls"),
              ],
            ),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>wpi()));
              },
              child: Container(
                height: 600,
                width: 400,
                child: ListView.builder(
                  itemCount: 1,
                  itemBuilder: (BuildContext, index) {
                    return Column(
                      children: [
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/sabbu.jpg"),
                            ),
                            title: Text("cheeku"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("Okay"),
                              ],
                            ),

                            trailing: Text("11:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/vk.jpg"),
                            ),
                            title: Text("Tulasi"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("Done"),
                              ],
                            ),

                            trailing: Text("11:30 AM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/ani.jpg"),
                            ),
                            title: Text("Dhanush"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("haaan"),
                              ],
                            ),

                            trailing: Text("10:20 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/ani.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/virat.jpg"),
                            ),
                            title: Text("Virat"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("hmmm"),
                              ],
                            ),

                            trailing: Text("11:11 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/rcb.jpg"),
                            ),
                            title: Text("RCB"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("mmm"),
                              ],
                            ),

                            trailing: Text("11:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/june3.jpg"),
                            ),
                            title: Text("RCB FAMILY"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("done"),
                              ],
                            ),

                            trailing: Text("18:18 AM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/monica.jpg"),
                            ),
                            title: Text("Ranjith"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("seri da"),
                              ],
                            ),

                            trailing: Text("06:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/sabbu.jpg"),
                            ),
                            title: Text("cheeku"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("Okay"),
                              ],
                            ),

                            trailing: Text("11:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/sabbu.jpg"),
                            ),
                            title: Text("cheeku"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("Okay"),
                              ],
                            ),

                            trailing: Text("11:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),
                        Container(
                          height: 80,
                          width: 400,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage("assets/img/sabbu.jpg"),
                            ),
                            title: Text("cheeku"),

                            subtitle: Row(
                              children: [
                                Icon(
                                  Icons.done_all,
                                  color: Colors.blue, // blue tick
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text("Okay"),
                              ],
                            ),

                            trailing: Text("11:18 PM"),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    name: "cheeku",
                                    image: "assets/img/sabbu.jpg",
                                  ),
                                ),
                              );
                            },
                          ),


                        ),

                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final String name;
  final String image;

  const ChatScreen({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leadingWidth: 70,
        leading: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(image),
            ),
          ],
        ),
        title: Text(name),
        actions: [
          Icon(Icons.call),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // Message list
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(10),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[300], // received msg
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("Hey, how are you?"),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green[200], // sent msg
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("I'm good!"),
                        SizedBox(width: 5),
                        Icon(
                          Icons.done_all,
                          color: Colors.blue, // blue tick
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("Shall we meet tomorrow?"),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Yes, sure!"),
                        SizedBox(width: 5),
                        Icon(
                          Icons.done_all,
                          color: Colors.blue,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Message input box
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.grey[200],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Type a message",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Icon(Icons.send, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
