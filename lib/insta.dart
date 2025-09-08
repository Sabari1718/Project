import 'package:flutter/material.dart';

class instag extends StatefulWidget {
  const instag({super.key});

  @override
  State<instag> createState() => _instagState();
}

class _instagState extends State<instag> {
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
                child: Icon(Icons.menu,size: 30,),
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
                                  image: DecorationImage(image: AssetImage("assets/img/monica.jpg")),
                                  shape: BoxShape.circle
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 160),
                                  child: Text("Sabari",style: TextStyle(fontSize: 17,),),
                                ),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 15.0),
                                          child: Text("100",style: TextStyle(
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
                                          padding: const EdgeInsets.only(left: 35),
                                          child: Text("100M",style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 35.0),
                                          child: Text("following"),
                                        )
                                      ],

                                    )
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                        Align(
                            alignment: Alignment.centerLeft,
                            child: Text("  Health/Beauty",style: TextStyle(color: Colors.grey,fontSize: 16),)),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text("Choose Vedistry, choose Ayurveda - Nourish ur body & mind naturally!",style: TextStyle(fontSize: 16),),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text("by Charak Pharma's 7 decades of Ayurveda expertise!",style: TextStyle(fontSize: 16),),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 30,
                                width: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(4),
                                    topLeft: Radius.circular(4),
                                    bottomRight: Radius.circular(4),
                                    bottomLeft: Radius.circular(4),
                                  ),
                                  color: Colors.black
                                ),
                                          child: Center(
                                          child: Text("Message", style: TextStyle(
                                          color: Colors.white,
                                          ),),
                              )),
                            ),
                            Container(
                              height: 30,
                              width: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(4),
                                  topLeft: Radius.circular(4),
                                  bottomRight: Radius.circular(4),
                                  bottomLeft: Radius.circular(4),
                                ),
                                color: Colors.black
                              ),
                              child: Center(
                                child: Text("contacts",style: TextStyle(
                                  color: Colors.white
                                ),),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 300,

                        )
                      ],
                    ),
                  ),
                )

              ];
            },
            body: Column(),
        )
    )
    );
  }
}
