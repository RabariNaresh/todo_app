
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class ApiHelper{
  Future<List?> fetchApiData()async {
    final response = await http.get(Uri.parse('https://dummyjson.com/todos'));

    if(response.statusCode==200)
    {
      List data = jsonDecode(response.body);
      print("data print ho gaya   ${data}");
      return data;
    }
    else
    {
      throw Exception('no data');
    }
  }
}