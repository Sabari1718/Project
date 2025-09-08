import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';



class bat extends StatefulWidget {
  const bat({super.key});

  @override
  State<bat> createState() => _batState();
}

const List<String> list = <String>['Quanity;1', '2', '3', '4'];
class _batState extends State<bat> {

  String dropdownValue = list.first;



  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar:
        AppBar(
          title: TextFormField(
            decoration: InputDecoration(
              prefixIcon:  Icon(Icons.search_rounded),
              hintText: "iphone 17 Promax",
              filled: true,
              fillColor: Colors.white,
              

              hintStyle: TextStyle(color: Colors.black),
             
             


              suffixIcon: SizedBox(
                width: 70,
                child: Row(
                  children: [
                    Icon(Icons.camera_alt_outlined),
                    Icon(Icons.mic),



                  ],


                ),


              ),



              border: OutlineInputBorder(

              ),





            ),
          ),

          actions: [
            Icon(Icons.document_scanner)
          ],
          backgroundColor: Colors.orangeAccent[400],


        ),

        body:
        Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.black12
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Row(
                        children: [

                        ],
                      ),
                      Row(
                        children: [

                        ],
                      ),
                    ],
                  ),
                  CarouselSlider.builder(
                      options: CarouselOptions(
                        height: 200,
                        aspectRatio: 16/9,
                        viewportFraction: 1,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay:false,
                        autoPlayInterval: Duration(seconds: 1),
                        autoPlayAnimationDuration: Duration(milliseconds: 800),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: false,
                        enlargeFactor: 0.3,
                        scrollDirection: Axis.horizontal,
                      ),
                      itemCount: 1,
                      itemBuilder: (BuildContext context,int itemindex,int pageviewIndex){
                        return Container(
                          height: 100,
                          width:400,
                          decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage("assets/img/pro.16.jpg"),
                                  fit: BoxFit.fill)
                          ),

                          child: Text(itemindex.toString()),


                        );
                      }

                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: AnimatedSmoothIndicator(
                        activeIndex: 0,
                        count: 6,
                        effect: WormEffect(),
                      ),
                    ),
                  ),

                  Container(
                    height: 100,
                    width: 350,
                    decoration: BoxDecoration(
                      color: Colors.white,
                    ),
                    child:
                    Column(
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height:50,
                                width: 50,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img/pro.16.jpg"))
                                ),
                              ),
                            ),SizedBox(height: 100,),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Text("Selling Fast",style: TextStyle(fontWeight: FontWeight.bold),),
                                    Text("1200+ orders in the last 30 ",style: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.bold),),

                                  ],
                                ),
                                Row(
                                  children: [
                                    Text("days",style: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.bold),),

                                  ],
                                ),

                              ],
                            )
                          ],
                        ),
                      ],
                    ),

                  ),
                     Row(
                       children: [
                         Text("Select Variant",style: TextStyle(fontWeight: FontWeight.bold),)
                         
                       ],
                     ),

                     Row(
                      children: [
                        Text("Color:blue",style: TextStyle(fontWeight: FontWeight.bold),),

                      ],
                    ),

                  Row(
                    children: [
                      Text("Storage: 256GB",style: TextStyle(fontWeight: FontWeight.bold),)
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Text("Apple iphone 17Pro Max (Desert Titanium,256 GB)",style: TextStyle(fontWeight: FontWeight.bold),),
                            Text("6 months no cost EMI plan with SBI credit card only",style: TextStyle(fontWeight: FontWeight.bold),),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(Icons.star,color: Colors.green,),
                        Icon(Icons.star,color: Colors.green,),
                        Icon(Icons.star,color: Colors.green,),
                        Icon(Icons.star,color: Colors.green,),
                        Icon(Icons.star,color: Colors.white,),
                        Text(" 4.0 .Good .  5,500   ratings",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(Icons.arrow_downward_sharp,size: 50,color: Colors.green,),
                        Text("55%",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                        RichText(
                            text:TextSpan(
                              children: [
                                TextSpan(
                                  text:'     \u20B9 1,49,999',
                                  style: TextStyle(fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold,decoration: TextDecoration.lineThrough),

                                ),
                                TextSpan(
                                  text: '  \u20B9 79,999',
                                  style: TextStyle(fontSize: 25,color: Colors.red,fontWeight: FontWeight.bold)

                                )
                              ]
                            ),
                        )

                      ],
                    ),
                  ),
                  Text("or pay   ₹ 64,800 + 100",style: TextStyle(fontWeight: FontWeight.bold),),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        ElevatedButton(onPressed: (){},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder()
                            ),



                            child:Text("Add to Cart",style: TextStyle(backgroundColor: Colors.white,color: Colors.black,fontSize: 27,fontWeight: FontWeight.bold,),)),

                        ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow,
                            shape: RoundedRectangleBorder()
                        ),
                            child: Text("Buy Now",
                              style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 27,fontWeight: FontWeight.bold),)),

                      ],
                    ),
                  ),




                ],
              ),
            )


        ),

        );
    }
}