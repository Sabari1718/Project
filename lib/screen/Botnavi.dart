import 'package:flutter/material.dart';

import '../BMI calculator.dart';
import '../GST calculator.dart';
import '../calculator.dart';
import '../flip.dart';
import '../instagram.dart';
import '../iphone.dart';
import '../login.dart';
import '../profile.dart';
import '../spotify.dart';
import 'normal.dart';



class Bot extends StatefulWidget {
  const Bot({super.key});

  @override
  State<Bot> createState() => _BotState();
}

class _BotState extends State<Bot> {


  int _index = 0 ;

  List screen = [


    calcu(),
    bmi(),
    GstCalculator(),
    profile(),


  ];

  void tap(a)
  {
    setState(() {
      _index = a;
    });
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: screen[_index],
        bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black,),label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.phone_android_sharp,color: Colors.black,),label: "profile"),
              BottomNavigationBarItem(icon: Icon(Icons.insert_emoticon_rounded,color: Colors.black,),label: "sabari"),

              BottomNavigationBarItem(icon: Icon(Icons.music_note,color: Colors.black,),label: "sabari"),

            ],
            currentIndex: _index,
            onTap: tap,
            )
        );
    }
}