import 'package:flutter/material.dart';

class PrincipalPage extends StatelessWidget {
  static const String routeName = '/principal';
  const PrincipalPage({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("Mi Principal"),
       backgroundColor: Colors.blue,
     ),
     body: Container(
       child: Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children: <Widget>[
             Text(
               "Hola Principal",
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
