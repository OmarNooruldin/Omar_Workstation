import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/OmarHos/Data/connection.dart';

class Departmentservice
{
  Future<List<dynamic>> getdepartments() async
  {
    final url = Uri.parse(ConnectionString.Departments);
    final response = await http.get(url);

    if(response.statusCode ==200)
    {
      // final Map<String,dynamic> data =
      // jsonDecode(response.body) ;

      final List<dynamic> departments =
      jsonDecode(response.body) ;

      return departments ;
    }
    else
    {
      throw Exception('Failed To Load Data ${response.statusCode}');
    }
  }
}