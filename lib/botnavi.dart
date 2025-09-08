import 'package:flutter/material.dart';
import 'package:qwe/newfile.dart';

class cvb extends StatefulWidget {
  const cvb({super.key});

  @override
  State<cvb> createState() => _cvbState();
}

class _cvbState extends State<cvb> {


  int _index = 0 ;

  List screen = [
    Text("Data"),

    mko()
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
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: "profile"),

          ],
        currentIndex: _index,
        onTap: tap,
      )
    );
  }
}
