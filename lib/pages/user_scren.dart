import 'package:flutter/material.dart';
import 'package:flutter_api/pages/api_model.dart';
import 'package:flutter_api/pages/api_service.dart';

class UserScren extends StatelessWidget {
  final ApiService apiService = ApiService();
   UserScren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
         title: Text('User Scren'),
       ),
      body:FutureBuilder<List<User>>(
          future: apiService.fetchUser(),
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }if (snapshot.hasError){
              return Text("Dta loading failed");
            }
            final user = snapshot.data!;
            return ListView.builder(
              itemCount: user.length,
                itemBuilder: (context, index){
                return ListTile(
                  title: Text(user[index].name),
                  subtitle: Text(user[index].email),
                );
                }
            );

          }
      ),
    );
  }
}
