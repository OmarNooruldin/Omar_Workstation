import 'package:flutter/material.dart';

class Landingscreen extends StatelessWidget {
  const Landingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Omar Hospital',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 28,
        )
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/Images/OmarHos.jpg'),
          const SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Departments :-',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),
              ElevatedButton(onPressed: (){},
                  child: Text('Departments')),
              const SizedBox(height: 50, width: 20,),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50,),
              Text('Doctors :-',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),
              ElevatedButton(onPressed: (){},
                  child: Text('Doctors')),
              Text('Departments :-',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),
              ElevatedButton(onPressed: (){},
                  child: Text('Departments')),
              const SizedBox(height: 100, width: 20,),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50,),
              Text('Doctors :-',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),
              ElevatedButton(onPressed: (){},
                  child: Text('Doctors')),
            ],
          )
        ],
      ),
    );
  }
}
