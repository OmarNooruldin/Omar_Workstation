import 'package:flutter/material.dart';
import 'package:myproject/AllWidgets/MyAppBarText.dart';
import 'package:myproject/main.dart';

class Listviewexample1 extends StatelessWidget {
   Listviewexample1({super.key});

  final List<String> items =
  List<String>.generate(20,(index)=>"Item ${index+1}");

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: MyappbarText(PageTitle: 'ExampleList1'),
      ),
      body: ListView.builder(
        itemCount: items.length,
          itemBuilder: (context,index)
      {
        return Text(items[index]);
      }),
    );
  }
}
