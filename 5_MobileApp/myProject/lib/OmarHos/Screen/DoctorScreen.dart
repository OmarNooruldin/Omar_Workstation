import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Screen/Appdrawer.dart';
import 'package:myproject/OmarHos/Service/DepartmentService.dart';
import 'package:myproject/OmarHos/Service/DoctorService.dart';

class Doctorscreen extends StatefulWidget {
  const Doctorscreen({super.key});

  @override
  State<Doctorscreen> createState() => _DoctorscreenState();
}

class _DoctorscreenState extends State<Doctorscreen> {

  final Doctorservice doctorservice = Doctorservice();

  late Future<List<dynamic>> doctors ;

  @override
  void initState() {
    super.initState();
    doctors = doctorservice.getdoctors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Doctors'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const Appdrawer(),
      backgroundColor: Colors.white24,
      body: FutureBuilder<List<dynamic>>(
          future: doctors,
          builder: (context,snapshot)
          {
            if(snapshot.connectionState== ConnectionState.waiting)
            {
              return Center(
                child: CircularProgressIndicator(),
              );
            }

            if(snapshot.hasError)
            {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Text('Error: ${snapshot.error}'),
                ),
              );
            }

            final doctorlist = snapshot.data ?? [] ;

            if(doctorlist.isEmpty)
            {
              return Center(
                child: Text('No Doctors'),
              );
            }
            return GridView.builder(
                padding: EdgeInsets.all(15),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount  : 1,
                    crossAxisSpacing: 10,
                    mainAxisSpacing : 10,
                    childAspectRatio: 0.75
                ),
                itemCount: doctorlist.length,
                itemBuilder: (context, index)
                {
                  final doctors = doctorlist[index];


                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                            child: Image.asset(
                              // department['thumbnail']?.toString() ?? '',
                              'assets/Images/doc.jpg',
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context,error,StackTrace)
                              {
                                return Center(child:Icon(Icons.image_not_supported));
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            doctors['lastName']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 7),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            doctors['speciality']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 7),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            doctors['licenseNumber']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
            );
          }
      ),
    );
  }
}
