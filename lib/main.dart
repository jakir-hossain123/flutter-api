import 'package:flutter/material.dart';
import 'package:flutter_api/pages/user_scren.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UserScren(),
    );
  }
}
