import 'package:flutter/material.dart';

class Gridlistview extends StatelessWidget {
  const Gridlistview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Example',
        style: TextStyle(
        fontSize: 24 ,
        fontWeight: FontWeight.bold,
        color: Colors.white  
        ),),
        backgroundColor: Colors.blue,
      ),
      body: GridView.count(
        mainAxisSpacing: 10,
          crossAxisSpacing: 15,
          crossAxisCount: 2,
        children: List.generate
          (20,
                (index){
            return Card(
              elevation: 10,
              color: Colors.amber,
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.apple_rounded),
                    SizedBox(height: 10,),
                    Text('Apple'),
                    Text('Price 0.00 SAR')
                  ],
                ),
              ),
            );
            }),
      ),
    );
  }
}
