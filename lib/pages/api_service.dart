import 'dart:convert';

import 'package:flutter_api/pages/api_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<User>> fetchUser()
  async{
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users')
    );
      if (response.statusCode == 200){
      final List data = jsonDecode(response.body);

      return data.map((e) => User.fromJson(e)).toList();
    }else{
      throw Exception('Failed to load data');
    }
  }
}