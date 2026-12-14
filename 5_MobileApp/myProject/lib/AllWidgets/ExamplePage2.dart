import 'package:flutter/material.dart';

class Examplepage2 extends StatelessWidget {
  const Examplepage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Row & Column Example'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Row'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.person, color: Colors.amber,size: 60,),
              Icon(Icons.apple, color: Colors.amber,size: 60,),
              Icon(Icons.update, color: Colors.amber,size: 60,),
            ],
          ),
          const SizedBox(height: 50,),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.person,color: Colors.amber,size: 60,),
          Icon(Icons.apple,color: Colors.amber,size: 60),
          Icon(Icons.update,color: Colors.amber,size: 60),
        ],
      ),
          const SizedBox(height: 20,),
          ElevatedButton(onPressed: (){}, 
              child: Text('ElevatedButton')),
          TextButton(onPressed: (){}, 
              child: Text('TextButton')),
          OutlinedButton(onPressed: (){}, 
              child: Text('OutlinedButton')),
          const SizedBox(height: 20,),
          ElevatedButton(onPressed: (){},
              child: Icon(Icons.add_box_rounded)),
          TextButton(onPressed: (){},
              child: Icon(Icons.home)),
          OutlinedButton(onPressed: (){},
              child: SizedBox(
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Add'),
                    Icon(Icons.add),
                  ],
                )
              )),
      ]
      ),
    );
  }
}
