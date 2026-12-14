import 'package:flutter/material.dart';

class Doctorscreen extends StatelessWidget {
  Doctorscreen({super.key});

  final List<String> doctors =
  List<String>.generate(10,((index) => "Doctors ${index + 1}"));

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
        body: ListView.builder(
          itemCount: doctors.length,
          itemBuilder: (context,index)
          {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
              child: ListTile(
                leading: const Icon(
                  Icons.label_important,
                  color: Colors.blue,
                  size: 15,
                ),
                title: Text(doctors[index]),
                subtitle: Text(doctors[index]),
                shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                ),
              ),
            );
          },
        )
    );
  }
}
