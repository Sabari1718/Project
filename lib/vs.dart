import 'package:flutter/material.dart';


class IOP extends StatelessWidget {
  const IOP({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
            children: [
              Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 200,
                        width: 150,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill),
                        ),
                      ),

                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              child: Container(
                                height: 120,
                                width: 70,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill),
                                ),
                              ),
                            ),
                            Container(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 120,
                                  width: 70,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          child: Container(
                            height:50,
                            width: 110,
                            decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage("img/nat.jpg"),fit:BoxFit.fill)
                            ),
                          ),
                        ),

                      ],
                    ),

                  ]
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill)
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 80,
                                    width: 80,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(image: AssetImage("img/.jpg"),fit: BoxFit.fill)
                                    ),

                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage("img/vk.jpg"),fit: BoxFit.fill)
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 80,
                                    width: 80,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(image: AssetImage("img/vk.jpg"),fit: BoxFit.fill)
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage("img/vk.jpg"),fit: BoxFit.fill)
                                      ),
                                    ),
                                  )

                                ],
                              )
                            ],
                          )
                        ],
                      ),

                    ],

                  )
                ],
              )




            ]
        )
        );



  }
}
