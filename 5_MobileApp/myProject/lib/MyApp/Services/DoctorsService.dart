import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/App3/Data/Connection.dart';

class Doctorsservice {

  Future<List<dynamic>> getdoctors() async
  {
  final url = Uri.parse(ConnectionString.Doctors);

  final response = await http.get(url);

  if(response.statusCode == 200)
  {
  final Map<String, dynamic> data = jsonDecode(response.body);

  final List<dynamic> doctors = data['Doctors'] as List<dynamic>;

  return doctors;
  }

  else
  {
  throw Exception('Failed To Load Data ${response.statusCode}');
  }
}
}