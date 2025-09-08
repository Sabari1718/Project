import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:qwe/screen/model.dart';

class mt extends StatefulWidget {
  const mt({super.key});

  @override
  State<mt> createState() => _azState();
}

class _azState extends State<mt> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:
        AppBar(
          title: TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              suffixIcon: SizedBox(
                width: 60,
                child: Row(
                  children: [
                    Icon(Icons.camera_alt_outlined),
                    Icon(Icons.mic),

                  ],
                ),
              ),
              hintText: "search or ask a question",
              border: OutlineInputBorder(),


            ),
          ),
          actions: [
            Icon(Icons.qr_code)

          ],
          backgroundColor: Colors.orange[400],
        ),

        body: SingleChildScrollView(
            child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 150,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (BuildContext,index){
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                              Container(
                              height: 70,
                              width: 50,



                              decoration: BoxDecoration(
                                image: DecorationImage
                                  (image: AssetImage(a[index]),fit: BoxFit.fill),
                                borderRadius: BorderRadius.circular(10),
                              ),

                            ),
                            Text(lis[index].text,style: TextStyle(fontWeight: FontWeight.bold),),


                            ],





                            ),
                          ),
                        );
                      }
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 350,
                      child: CarouselSlider.builder(
                        options: CarouselOptions(
                          height: 150,
                          aspectRatio: 16/10,
                          viewportFraction: 1,
                          initialPage: 0,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 2),
                          autoPlayAnimationDuration: Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: true,
                          enlargeFactor: 0.3,
                          // onPageChanged: callbackFunction,
                          scrollDirection: Axis.horizontal,
                        ),
                        itemCount: 6,
                        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
                          return Container(
                            height: 300,
                            width: 300,
                            decoration:BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(image: AssetImage("assets/img/sv.jpg"),fit: BoxFit.fill),
                            ),
                            child: Text(itemIndex.toString()),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Padding(
                      padding: const EdgeInsets.only(left: 8.0,),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 220,

                          decoration: BoxDecoration(
                              color: Colors.pinkAccent,
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Still looking for these",style: TextStyle(fontWeight: FontWeight.bold),),




                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 150,
                                  // width: 500,
                                  decoration: BoxDecoration(
                                    border: Border.all(),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  //color: Colors.pink[200],
                                  child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: 5,
                                      itemBuilder: (BuildContext,index){
                                        return Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child:Card (
                                            elevation: 12,
                                            child: Column(
                                              children: [

                                                Container(
                                                  height: 100,
                                                  width: 100,



                                                  decoration: BoxDecoration(
                                                    image: DecorationImage
                                                      (image: AssetImage(a[index]),fit: BoxFit.fill),
                                                    borderRadius: BorderRadius.circular(10),

                                                  ),

                                                ),
                                                Text(lis[index].text),
                                              ],
                                            ),
                                          ),
                                        );
                                      }
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distributes text and icon
                            children: [
                              Text(
                                "Popular Grocery Products For You",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              Icon(Icons.arrow_circle_right_outlined),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 200,

                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: a.length,
                          itemBuilder: (BuildContext,index){
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Container(
                                    height: 100,
                                    width: 150,
                                    decoration: BoxDecoration(
                                      image: DecorationImage
                                        (image: AssetImage(a[index]),fit: BoxFit.fill),
                                      borderRadius: BorderRadius.circular(20),
                                    ),

                                  ),
                                  Text(lis[index].text),

                                ],
                              ),

                            );
                          }
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distributes text and icon
                            children: [
                              Text(
                                "Suggested For You",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              Icon(Icons.arrow_circle_right_outlined),
                            ],
                          ),
                        ),
                      ],
                    ),


                    SizedBox(height: 400,
                      child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1/1.5
                          ),
                          itemCount: 10,
                          itemBuilder: (BuildContext,index)
                          {
                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:
                                  Container(
                                    height: 200,
                                    width: 200,
                                    decoration: BoxDecoration(
                                      image: DecorationImage
                                        (image: AssetImage("assets/img/sj.jpg"),fit: BoxFit.fill),
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(10)
                                    ),
                                  ),
                                  
                                
                                
                                ),
                                Text("sky",style: TextStyle(fontWeight: FontWeight.bold),)
                              ],
                            );
                            
                          }
                      ),
                    ),

                  ],
                ),


              ],

            ),
            ),
        );
    }
}