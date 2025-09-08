import 'package:flutter/material.dart';

class cbe extends StatefulWidget {
  const cbe({super.key});

  @override
  State<cbe> createState() => _cbeState();
}

class _cbeState extends State<cbe> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 350,
                    width: 350,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/img/sj.jpg"),fit: BoxFit.fill)
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
