import 'package:flutter/material.dart';
import 'package:youtube/AppNavBar.dart';
import 'package:youtube/BodyContent.dart';
import 'package:youtube/BottomNavBar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: YouTube(),
    );
  }
}

class YouTube extends StatelessWidget {
  const YouTube({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppNavBar(),
            BodyContent(),
            Expanded(child: SizedBox()),
            BottomNavBar()
          ],
        ),
      ),
    );
  }
}