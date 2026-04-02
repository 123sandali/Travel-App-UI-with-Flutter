import 'package:flutter/material.dart';
import 'package:travel_app_ui/screens/destination_screen.dart';
import 'package:travel_app_ui/screens/homepage_screen.dart';
//import 'package:travel_app_ui/screens/homepage_screen.dart';
//import 'package:travel_app_ui/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomepageScreen(),
    );
  }
}
