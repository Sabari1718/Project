
import 'package:flutter/material.dart';

class Pack extends StatefulWidget {
  const Pack({super.key});

  @override
  State<Pack> createState() => _PackState();
}

class _PackState extends State<Pack> {
  get CarouselSlider => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              height: 400,
              child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2),
                  itemCount: 4,
                  itemBuilder: (BuildContext, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100, width: 150, color: Colors.red,

                      ),
                    );
                  }
              ),
            ),


            Container(
              height: 200,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (BuildContext, index) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 100, width: 150, color: Colors.red,

                          ),
                        ),
                        Text("data")
                      ],
                    );
                  }
              ),
            ),

            CarouselSlider.builder(
                options: (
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
                itemCount: 15,
                itemBuilder: (BuildContext context, int itemIndex,
                    int pageViewIndex) {
                  return Container(
                    height: 300, width: 300, color: Colors.red,
                    child: Text(itemIndex.toString()),
                  );
                }
            )

          ],
        ),
      ),
    );
  }
}