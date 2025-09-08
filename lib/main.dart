import 'package:flutter/material.dart';
import 'package:qwe/amazon.dart';
import 'package:qwe/botnavi.dart';
import 'package:qwe/spotify.dart';
import 'package:qwe/website.dart';
import 'package:qwe/wp.dart';
import 'package:qwe/wp2.dart';

import 'bat.dart';
import 'burger.dart';
import 'chat.dart';
import 'flip.dart';
import 'fun.dart';
import 'instagram.dart';
import 'iphone.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:wpi(),
    );
  }
}

