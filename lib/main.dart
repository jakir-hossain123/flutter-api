import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main (){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ApiScreen(),
    );
  }
}

class ApiScreen extends StatelessWidget {
  Future<List<dynamic>> fetchUsers()async{
    final response = await http.get(
      Uri.parse(
          'https://jsonplaceholder.typicode.com/users'
          ));
    return jsonDecode(response.body);
  }
  const ApiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[300],
      appBar: AppBar(
        title: Text('miniman api'),
        centerTitle: true,
      ),
      body:
      FutureBuilder(
          future: fetchUsers(),
          builder: (context,snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            }
            if (!snapshot.hasData) {
              final user = snapshot.data!;
              return ListView.builder(
                  itemCount: user.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(user[index]['name'],
                      ),
                      subtitle: Column(
                        children: [
                          Text(user[index]['phone']),
                          Text(user[index]['email'])
                        ],
                      ),
                    );
                  }
              );
            }
          }
      ),

    );
  }
}

