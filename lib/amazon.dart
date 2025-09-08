
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class az extends StatefulWidget {
  const az({super.key});

  @override
  State<az> createState() => _azState();
}

class _azState extends State<az> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: SizedBox(
              width: 60,
              child: Row(
                children: [
                  Icon(Icons.linked_camera),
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
      ),
      body: SingleChildScrollView(
        child:
        Column(
          children: [

            CarouselSlider.builder(
              options: CarouselOptions(
                height: 200,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                //  onPageChanged: callbackFunction,
                scrollDirection: Axis.horizontal,
              ),
              itemCount: 6,
              itemBuilder: (BuildContext context, int itemIndex,
                  int pageViewIndex) {
                return Container(
                  height: 300,
                  width: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/img/sj.jpg"),
                        fit: BoxFit.fill),
                  ),
                  child: Text(itemIndex.toString()),
                );
              },
            ),
            Column(
              children: [
                SizedBox(height: 200,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (BuildContext,index){
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 100,
                            width: 150,
                            decoration: BoxDecoration(
                              image: DecorationImage
                                (image: AssetImage("assets/img/sj.jpg"),fit: BoxFit.fill),
                            ),

                          ),
                        );
                      }
                  ),
                ),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/img/sk.jpg"),fit: BoxFit.fill)
                  ),
                ),

                SizedBox(height: 200,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (BuildContext,index){
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 100,
                            width: 150,
                            decoration: BoxDecoration(
                              image: DecorationImage
                                (image: AssetImage("assets/img/sk.jpg"),fit: BoxFit.fill),
                            ),

                          ),
                        );
                      }
                  ),
                ),
                SizedBox(height: 100,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                      ),
                      itemCount: 4,
                      itemBuilder: (BuildContext,index)
                      {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 100,
                            width: 150,
                            decoration: BoxDecoration(
                              image: DecorationImage
                                (image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill),
                            ),


                          ),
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
