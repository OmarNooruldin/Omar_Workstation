import 'package:flutter/material.dart';
import 'package:myproject/OmarHos//Screen/AppointmentScreen.dart';
import 'package:myproject/OmarHos/Screen/Appdrawer.dart';
import 'package:myproject/OmarHos/Screen/DepartmentScreen.dart';
import 'package:myproject/OmarHos/Screen/DoctorScreen.dart';


class Landingscreen extends StatelessWidget {
  const Landingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      drawer: const Appdrawer(),
        appBar: AppBar(
          title: Text('Omar Hospital',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
              )
          ),
          backgroundColor: Colors.lightBlue,
          centerTitle: true,
        ),
        backgroundColor: Colors.white24,
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/Images/OmarHos.jpg',
              height: 400,
              width: 450,),
              const SizedBox(height: 50,),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade200),
            ),
              child: Text('Core Specialties & Services :-'
                  '\n Cardiac Care: '
                  'Heart catheterization labs, angiography, angioplasty, stenting, CABG, minimally invasive heart surgery, valve procedures, and cardiac ICUs.'
                  '\n \n Medical & Surgical Units:- '
                  '\n Internal medicine, general and pediatric surgery, neurosurgery, orthopedics, urology, gastroenterology, pulmonology, endocrinology, dermatology, psychiatry, and a kidney transplant unit.'
                  '\n \n Support & Diagnostics:- '
                  '\n 24-hour emergency care, ICUs, diagnostic imaging and laboratory services, rehabilitation/physiotherapy, and an on-site pharmacy. '
                ,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.blueGrey,
                  color: Colors.white
                ),
              ),
          ),
            ],
          ),
        ),
      );
  }
}
