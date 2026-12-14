import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Screen/Appdrawer.dart';
import 'package:myproject/OmarHos/Service/DepartmentService.dart';

class Departmentsscreen extends StatefulWidget {
  const Departmentsscreen({super.key});

  @override
  State<Departmentsscreen> createState() => _DepartmentsscreenState();
}

class _DepartmentsscreenState extends State<Departmentsscreen> {

  final Departmentservice departmentservice = Departmentservice();

  late Future<List<dynamic>> departments ;

  @override
  void initState() {
    super.initState();
    departments = departmentservice.getdepartments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Departments'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const Appdrawer(),
      backgroundColor: Colors.white24,
      body: FutureBuilder<List<dynamic>>(
          future: departments,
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

            final departmentlist = snapshot.data ?? [] ;

            if(departmentlist.isEmpty)
            {
              return Center(
                child: Text('No Departments'),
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
                itemCount: departmentlist.length,
                itemBuilder: (context, index)
                {
                  final department = departmentlist[index];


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
                              'assets/Images/OmarHos.jpg',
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
                            department['name']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 7),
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
