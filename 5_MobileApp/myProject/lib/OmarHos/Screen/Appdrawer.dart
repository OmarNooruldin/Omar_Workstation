import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Screen/AppointmentScreen.dart';
import 'package:myproject/OmarHos/Screen/DepartmentScreen.dart';
import 'package:myproject/OmarHos/Screen/DoctorScreen.dart';
import 'package:myproject/OmarHos/Screen/LandingScreen.dart';

class Appdrawer extends StatelessWidget {
  const Appdrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.lightBlue,
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: 50.0),
        children: [
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              // Close the drawer first
              Navigator.pop(context);
              // Navigate to HomePage
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Landingscreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.schedule),
            title: const Text('Make appointment'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  AppointmentScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.local_hospital),
            title: const Text('Departments'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Departmentsscreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.medical_information),
            title: const Text('Doctors'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Doctorscreen()),
              );
            },
          )
        ],
      ),
    );
  }
}
