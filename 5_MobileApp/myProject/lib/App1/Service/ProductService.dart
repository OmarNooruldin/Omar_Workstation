import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/App1/Data/ConnectionString.dart';

class ProductService
{
  Future<List<dynamic>> getproducts() async
  {
    final url = Uri.parse(ConnectionString.Products);

    final response = await http.get(url);

    if(response.statusCode==200)
    {
      final Map<String,dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> listproducts = data['products'] as List<dynamic> ;
      return listproducts ;
    }
    else{
      throw Exception('Failed to Load Products : ${response.statusCode}');
    }


  }

  Future<Map<String,dynamic>> getproductbyId(Id) async
  {
    final url = Uri.parse(ConnectionString.ProductById(Id));

    final response = await http.get(url);

    if(response.statusCode==200)
    {
      final Map<String,dynamic> data = jsonDecode(response.body);

      return data ;
    }
    else{
      throw Exception('Failed to Load Products : ${response.statusCode}');
    }

  }
}