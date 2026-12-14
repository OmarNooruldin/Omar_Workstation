import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myproject/OmarHos/Data/connection.dart';
import 'package:myproject/OmarHos/Screen/LoginScreen.dart';

class Accountservice
{
  Future<Map<String,dynamic>> Login(String email, String password) async
  {
    final url = Uri.parse(ConnectionString.Login);

    final response = await http.post(url,headers: {
      'Content-Type': 'application/json',
    },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    ).timeout(const Duration(seconds: 15));

    if(response.statusCode==200)
      {
        final Map<String,dynamic> user = jsonDecode(response.body);
        return user;
      }
    else
      {
        throw Exception('Failed to login ${response.statusCode}');
      }
  }
}