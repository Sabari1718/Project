import 'package:flutter/material.dart';

class ert extends StatefulWidget {
  const ert({super.key});

  @override
  State<ert> createState() => _ertState();
}

class _ertState extends State<ert> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/img/sv.jpg"),fit: BoxFit.fill)
        ),
      ),
    );
  }
}
