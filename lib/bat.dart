import 'package:flutter/material.dart';

class rty extends StatelessWidget {
  const rty({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Container(
                  height: 200,
                  width: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 100,
                          width: 80,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 90,
                      width: 180,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit:BoxFit.fill),
                     ),
                    ),
                  ),


                ],



              ),
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Container(
                  height: 200,
                  width: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill)
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 100,
                          width: 80,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill)
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 100,
                          width: 80,
                          decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit:BoxFit.fill)
                          ),
                        ),
                      ),
                      ]),

                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 100,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit:BoxFit.fill)
                              ),
                            ),
                          ),
    Container(
    height: 100,
    width: 80,
    decoration: BoxDecoration(
    image: DecorationImage(image: AssetImage("assets/img/sab.jpg"),fit: BoxFit.fill)
    ),







                      ),




                ],

              )
              
            ],
          )




        ],

      ),
    ]
    )

    );
  }
}
