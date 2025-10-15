import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana6c/home.dart';
import 'package:semana6c/home2.dart';
import 'package:semana6c/src/screen/configuracion.dart';
import 'package:semana6c/src/screen/estilo.dart';
import 'package:semana6c/src/screen/principal.dart';
import 'package:semana6c/thema_provider.dart';
import 'package:semana6c/user_provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo con Provider',
      theme: ThemeData(brightness: Brightness.light, primarySwatch: Colors.indigo),
      darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: themeProvider.themeMode,
      initialRoute: HomePage.routeName,
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        Home2Page.routeName: (context) => const Home2Page(),
        PrincipalPage.routeName: (context) => const PrincipalPage(),
        EstiloPage.routeName: (context) => const EstiloPage(),
        ConfiguracionPage.routeName: (context) => const ConfiguracionPage(),
      },
    );
  }
}
