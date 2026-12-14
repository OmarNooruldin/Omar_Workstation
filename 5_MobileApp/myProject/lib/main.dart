import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Screen/LandingScreen.dart';



  void main() {
  runApp(MyApp());
 }

class MyApp extends StatelessWidget
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter App',
      home: Landingscreen(),
    );
  }
}