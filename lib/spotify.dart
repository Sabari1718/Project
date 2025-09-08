import 'package:flutter/material.dart';

class spot extends StatefulWidget {
  const spot({super.key});

  @override
  State<spot> createState() => _spotState();
}

class _spotState extends State<spot> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext, bool) {
            return [
              SliverAppBar(
                backgroundColor: Colors.red,
                expandedHeight: 500,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: Text("Find in Playlist"),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.greenAccent,
                          Colors.black,
                        ],
                        stops: [0.0, 1.0],
                        begin: FractionalOffset.topCenter,
                        end: FractionalOffset.bottomCenter,
                        tileMode: TileMode.repeated,
                      ),
                    ),
                    child: FlexibleSpaceBar(
                      background: Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  height: 40,
                                  width: 250,
                                  child: TextFormField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(
                                        Icons.search, color: Colors.white,),
                                      hintText: "Find in Playlist",
                                      hintStyle: TextStyle(color: Colors.white),
                                      filled: true,
                                      fillColor: Colors.brown,
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide.none,

                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 40,
                                width: 70,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                        color: Colors.brown
                                    ),
                                    color: Colors.brown
                                ),
                                child: Center(child: Text("Sort",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.white),)),
                              ),
                            ],
                          ),
                          Card(
                            elevation: 10,
                            child: Container(
                              height: 200,
                              width: 150,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage("assets/img/sabbu.jpg"),
                                      fit: BoxFit.fill)
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("SABARI DRUGS", style: TextStyle(
                                fontSize: 20, color: Colors.yellow),),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 25,
                                  width: 25,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/img/ani.jpg"),
                                      fit: BoxFit.fill,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),

                              RichText(
                                text: TextSpan(
                                    text: "Made for ",
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: Colors.grey,
                                    ),
                                    children: [
                                      TextSpan(
                                          text: "Anirudh",
                                          style: TextStyle(
                                            fontSize: 17,
                                            color: Colors.white,
                                          )
                                      ),
                                    ]
                                ),
                              ),


                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RichText(
                              text: TextSpan(
                                  text: "About ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                  children: [
                                    TextSpan(
                                        text: "recommendations and the impact of promotion",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                        )
                                    ),
                                  ]
                              ),
                            ),
                          ),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text("  423,332 saves . 3h 28min",
                                style: TextStyle(color: Colors.grey),)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 40,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  "assets/img/ani.jpg"),
                                              fit: BoxFit.fill),
                                          border: Border.all(
                                              color: Colors.grey),
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(Icons.add_circle_outline,
                                      color: Colors.grey, size: 30,),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(
                                      Icons.arrow_circle_down_outlined,
                                      color: Colors.grey, size: 30,),
                                  ),

                                  Icon(Icons.more_vert, color: Colors.grey,
                                    size: 30,)
                                ],
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(Icons.shuffle_outlined,
                                      color: Colors.green, size: 30,),
                                  ),
                                  Icon(Icons.play_circle, color: Colors.green,
                                    size: 50,)
                                ],
                              )
                            ],
                          ),


                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ];
          },
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 4000,
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    itemCount: 20,
                    itemBuilder: (BuildContext context, int index) {
                      return ListTile(
                        leading: Image(image: AssetImage("assets/img/monica.jpg"),
                          height: 50,
                          width: 50,),
                        title: Text("Monika"),
                        subtitle: Text("Anirudh Ravichander, Monica(From""Coolie"),
                        trailing: Icon(Icons.more_vert),
                      );

                    },
                  ),
                ),

              ],

            ),

          )

          ,
        )

    );
  }
}