import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana6c/src/screen/configuracion.dart';
import 'package:semana6c/src/screen/estilo.dart';
import 'package:semana6c/src/screen/principal.dart';
import 'package:semana6c/user_provider.dart';

class HomePage extends StatelessWidget {
  static const String routeName = '/home'; // 👈 constante estática
  const HomePage({super.key});

  Widget getItem(Icon icon, String title, BuildContext context, String route) {
    return ListTile(
      leading: icon,
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.pushNamed(context, route); // 👈 Navega a la ruta
      },
    );
  }

  Widget getList(BuildContext context) {
    return ListView(
      children: <Widget>[
        getItem(
          const Icon(Icons.settings),
          'Configuración',
          context,
          ConfiguracionPage.routeName,
        ),
        getItem(
          const Icon(Icons.home),
          'Página Principal',
          context,
          PrincipalPage.routeName,
        ),
        getItem(
          const Icon(Icons.settings),
          'Estilo',
          context,
          EstiloPage.routeName,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(
      context,
    ); // 👈 accedemos al nombre
    return Scaffold(
      appBar: AppBar(title: Text("Hola, ${userProvider.name} 👋")),
      drawer: Drawer(
        child: getList(context), // 👈 ahora recibe el context
      ),
      body: const Center(child: Text("Bienvenido a la página principal Home")),
    );
  }
}
