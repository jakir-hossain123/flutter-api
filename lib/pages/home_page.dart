
import 'package:flutter/material.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(''
              'api: flutter app get or sent data from another server'
              'flutter --> server -->json-->ui'
              'rest api: Rest api হলো কিছু নিয়মঃ 1.url থাকবে ,2. HTTP method থাকবে ,Response  JSON '
              'HTTP method : Get ,post, Put, Delete'
              'Json = Data format'// fluter ei data parse kore ui banay
              'code = > 200 -> success, 201-> created, 400-> bad request,404->not found ,500 server error'
              'in flutter to call api need http package'
              'async-> this process will take some time and await-> wait until the data comes '




          )
        ],
      ),
    );
  }
}
