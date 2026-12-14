import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/OmarHos/Data/connection.dart';

class Appointmentservice
{
  Future<List<dynamic>> getappointments() async
  {
    final url = Uri.parse(ConnectionString.Appointments);
    final response = await http.get(url);

    if(response.statusCode ==200)
    {
      final Map<String,dynamic> data =
      jsonDecode(response.body) ;

      final List<dynamic> appointments =
      data['appointments'] as List<dynamic> ;

      return appointments ;
    }
    else
    {
      throw Exception('Failed To Load Data ${response.statusCode}');
    }
  }
}