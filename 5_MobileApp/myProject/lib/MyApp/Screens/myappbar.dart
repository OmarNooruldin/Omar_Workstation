import 'package:flutter/material.dart';

class Myappbar extends StatelessWidget {
  String PageTitle;
  Myappbar({super.key,required this.PageTitle});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      title: Text(
        PageTitle,
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
            letterSpacing: 1.5
        ),
      ),
      centerTitle: true,
    );
  }
}