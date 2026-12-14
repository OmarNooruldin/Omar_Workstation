import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/OmarHos/Data/connection.dart';

class Doctorservice
{
  Future<List<dynamic>> getdoctors() async
  {
    final url = Uri.parse(ConnectionString.Doctors);
    final response = await http.get(url);

    if(response.statusCode ==200)
    {
      // final Map<String,dynamic> data =
      // jsonDecode(response.body) ;

      final List<dynamic> doctors =
      jsonDecode(response.body) ;

      return doctors ;
    }
    else
    {
      throw Exception('Failed To Load Data ${response.statusCode}');
    }
  }
}