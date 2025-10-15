import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _name = "Invitado"; // Valor inicial

  String get name => _name;

  UserProvider() {
    _loadName(); // 👈 Cargar nombre al iniciar
  }

  void setName(String newName) async {
    _name = newName;
    notifyListeners();

    // Guardar en SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("userName", newName);
  }

  void _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString("userName") ?? "Invitado";
    notifyListeners();
  }
}

