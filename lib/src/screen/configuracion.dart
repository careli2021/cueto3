import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana6c/thema_provider.dart';
import 'package:semana6c/user_provider.dart';

class ConfiguracionPage extends StatelessWidget {
  static const String routeName = '/configuracion';
  const ConfiguracionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    final TextEditingController nameController = TextEditingController(
      text: userProvider.name,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Configuración")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tema
          SwitchListTile(
            title: const Text("Modo oscuro"),
            value: themeProvider.themeMode == ThemeMode.dark,
            onChanged: (value) {
              themeProvider.toggleTheme(value);
            },
          ),
          const SizedBox(height: 20),
          // Nombre
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: "Ingresa tu nombre",
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              userProvider.setName(value); // Guarda en provider
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              userProvider.setName(nameController.text);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Nombre guardado")));
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }
}
