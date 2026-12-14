import 'package:flutter/material.dart';
import 'package:myproject/AllWidgets/MyAppBarText.dart';

class Listviewexample3 extends StatelessWidget {
   Listviewexample3({super.key});

   final List<String> items = List<String>.generate(
     20,(index)=> "Items ${index + 1}"
   );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MyappbarText(PageTitle: 'Example3 ListView'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: items.length,
          itemBuilder: (context,index)
          {
            return Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              child: ListTile(
                leading: Icon(Icons.video_call,
                size: 10,
                color: Colors.blue),
                title: Text(items[index]),
                trailing: Icon(Icons.home),
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
              ),
            );
          }),
    );
  }
}
