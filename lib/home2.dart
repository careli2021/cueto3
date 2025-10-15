import 'package:flutter/material.dart';
import 'package:semana6c/src/screen/configuracion.dart';
import 'package:semana6c/src/screen/estilo.dart';
import 'package:semana6c/src/screen/principal.dart';

class Home2Page extends StatefulWidget {
  static const String routeName = '/home2'; // 👈 constante estática
  const Home2Page({super.key});

  @override
  State<Home2Page> createState() => _Home2PageState();
}

class _Home2PageState extends State<Home2Page> {
  int _selectedIndex = 0;

  // Lista de pantallas asociadas a cada item
  final List<Widget> _pages = const [
    PrincipalPage(),
    EstiloPage(),
    ConfiguracionPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Demo con BottomNavigationBar")),
      body: _pages[_selectedIndex], // 👈 Muestra la pantalla seleccionada
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Principal'),
          BottomNavigationBarItem(icon: Icon(Icons.style), label: 'Estilo'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Config'),
        ],
      ),
    );
  }
}
