import 'package:flutter/material.dart';

class abotPage extends StatelessWidget {
  const abotPage({super.key});

  @override
  Widget build(BuildContext context) {
 return Scaffold(
   appBar: AppBar(
     title: Text("Mi AppBar"),
     backgroundColor: Colors.blue,
   ),
   body: Container(
     child: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: <Widget>[
           Text(
             "Hola Flutter",
             style: TextStyle(
               fontSize: 24,
               fontWeight: FontWeight.bold,
             ),
           ),
         ],
       ),
     ),
   ),
 );
  }
}

