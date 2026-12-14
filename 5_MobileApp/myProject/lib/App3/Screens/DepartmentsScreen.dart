import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Service/DepartmentService.dart';

class Departmentscreen extends StatefulWidget {
  const Departmentscreen({super.key});

  @override
  State<Departmentscreen> createState() => _DepartmentsscreenState();
}


final List<String> departments =
List<String>.generate(10,((index) => "Departments ${index + 1}"));

class _DepartmentsscreenState extends State<Departmentscreen>
{
  final Departmentservice departmentservice = Departmentservice();

  late Future<List<dynamic>> departments;

  @override
  void initState() {
    super.initState();
    departments = departmentservice.getdepartments();
  }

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
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
      ),
      body:
      FutureBuilder<List<dynamic>>(
          future: departments,
          builder: (context,snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(padding: EdgeInsets.all(15),
                  child: Text('Error: ${snapshot.error}'),
                ),
              );
            }

            final departmentlist = snapshot.data ?? [];

            if (departmentlist.isEmpty) {
              return Center(
                child: Text('No Departments'),
              );
            }
            return
              ListView.builder(
                itemCount: departmentlist.length,
                itemBuilder: (context, index)
                {
                  final department = departmentlist[index];
                  return Container(
                    padding: EdgeInsets.symmetric(
                        vertical: 5, horizontal: 10),
                    child: ListTile(
                      leading: const Icon(
                        Icons.label_important,
                        color: Colors.blue,
                        size: 15,
                      ),
                      title: Text(department['Name']),
                      subtitle: Text(department['Name']),
                      tileColor: Colors.amber,
                      shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                      ),
                    ),
                  );
                },
              );
          }),
    );
  }
}
