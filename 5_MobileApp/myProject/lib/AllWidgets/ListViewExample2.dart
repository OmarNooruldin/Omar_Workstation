import 'package:flutter/material.dart';
import 'package:myproject/AllWidgets/MyAppBarText.dart';

class Listviewexample2 extends StatelessWidget {
   Listviewexample2({super.key});

  final List<String> items =
  List<String>.generate(10,((index) => "Item ${index + 1}"));

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: MyappbarText(PageTitle: 'Example2'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: items.length,
          itemBuilder: (context,index)
          {
            return Container(
              padding: EdgeInsets.symmetric(
                  vertical: 4,
              horizontal: 10),
              child: ListTile(
                leading: const Icon(Icons.label_important,
                color: Colors.blue,
                size: 15),
                title: Text(items[index]),
                subtitle: Text(items[index]),
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
              ),
            );
          }),
    );
  }
}
