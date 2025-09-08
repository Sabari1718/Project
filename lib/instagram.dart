import 'package:flutter/material.dart';


class insta extends StatefulWidget {
  const insta({super.key});

  @override
  State<insta> createState() => _instaState();
}

class _instaState extends State<insta> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
            appBar: AppBar(
              title: Text("Instagram"),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.notifications_none,size: 30,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.more_vert,size: 30,),
                ),
              ],
            ),
            body: NestedScrollView(
              headerSliverBuilder: (BuildContext,bool)
              {
                return [
                  SliverAppBar(
                    automaticallyImplyLeading: false,
                    pinned: true,
                    toolbarHeight: 400,
                    floating: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Column(

                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 75,
                                  width: 75,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img/sabbu.jpg"),fit: BoxFit.fill),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 160),
                                    child: Text("Sabari__cheeku_18",style: TextStyle(fontSize: 14,color: Colors.red),),
                                  ),
                                  Row(
                                    children: [
                                      Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text("18",style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 8.0),
                                            child: Text("posts"),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 35),
                                            child: Text("18M",style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 35.0),
                                            child: Text("followers"),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 20),
                                            child: Text("18",style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 35.0),
                                            child: Text("following"),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),

                                ],
                              )
                            ],
                          ),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text("Carpediem!",style: TextStyle(color: Colors.red,fontSize: 16),)),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text("Attitude Unmatched. Cricket is My First Love! my second love is virat! RCB is not a team its an ",style: TextStyle(fontSize: 16),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text("Cricket Runs in My Veins. Style Over Everything ",style: TextStyle(fontSize: 16),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),

                            child: Text("The wait is Over june 3",style: TextStyle( color:Colors.red,fontSize: 16),),

                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(4),
                                      topLeft: Radius.circular(4),
                                      bottomRight: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                    color: Colors.grey[400],
                                  ),
                                  child: Center(
                                    child: Text("Edit profile", style: TextStyle(
                                      color: Colors.black,
                                    ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(4),
                                      topLeft: Radius.circular(4),
                                      bottomRight: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                    color: Colors.grey[400],
                                  ),
                                  child: Center(
                                    child: Text("share profile", style: TextStyle(
                                      color: Colors.black,
                                    ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(4),
                                      topLeft: Radius.circular(4),
                                      bottomRight: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                    color: Colors.grey[400],
                                  ),
                                  child: Center(
                                    child: Text("Contact", style: TextStyle(
                                      color: Colors.black,
                                    ),),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 140,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: 5,
                              itemBuilder: (BuildContext,  index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [

                                      Container(
                                        height: 70,
                                        width: 70,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage("assets/img/rcb.jpg"), fit: BoxFit.fill),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("june 3"),
                                      ),

                                    ],
                                  ),
                                );

                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    bottom: TabBar(
                        tabs: [
                          Tab(
                            icon: Icon(Icons.menu),
                          ),
                          Tab(
                            icon: Icon(Icons.video_collection_outlined),
                          ),
                          Tab(
                            icon: Icon(Icons.person_pin_outlined),
                          )
                        ]
                    ),
                  )
                ];
              }, body: TabBarView(children:
            [
              Container(
                child: SizedBox(
                  height: 1000,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2),
                      itemCount: 10,
                      itemBuilder: (BuildContext,index)
                      {
                        return Card(
                          elevation: 9,
                          child: Column(
                            children: [

                              Container(
                                height: 130,
                                width: 200,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img/virat.jpg"), fit: BoxFit.fill)
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("virat", style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.red,
                                ),),
                              )
                            ],
                          ),
                        );
                      }
                  ),
                ),
              ),
              Container(
                child: SizedBox(
                  height: 1000,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2),
                      itemCount: 10,
                      itemBuilder: (BuildContext,index)
                      {
                        return Card(
                          elevation: 9,
                          child: Column(
                            children: [

                              Container(
                                height: 130,
                                width: 200,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img/monica.jpg"), fit: BoxFit.fill)
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("coolie", style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.red,
                                ),),
                              )
                            ],
                          ),
                        );
                      }
                  ),
                ),
              ),
              Container(
                child: SizedBox(
                  height: 1000,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2),
                      itemCount: 10,
                      itemBuilder: (BuildContext,index)
                      {
                        return Card(
                          elevation: 9,
                          child: Column(
                            children: [

                              Container(
                                height: 130,
                                width: 200,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img/june3.jpg"), fit: BoxFit.fill),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Royals", style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.red,
                                ),),
                              ),

                            ],
                          ),
                        );
                      }
                  ),
                ),
              )
            ]),

            ),
            ),
        );
    }
}