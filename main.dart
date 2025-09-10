import 'package:flutter/material.dart';
import 'hola_mundo.dart';
import 'hola_mundo_10.dart';
import 'hola_mundo_incremental.dart';
import 'registro.dart';
import 'rps_game.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App completa Flutter',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.purple[100],
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú Drawer", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.purpleAccent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.pinkAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.transparent),
                child: Text(
                  "Menú de ejemplos",
                  style: TextStyle(color: Colors.black, fontSize: 24),
                ),
              ),
              _drawerItem(context, "Hola Mundo simple", const HolaMundo()),
              _drawerItem(context, "Hola Mundo x10", const HolaMundo10()),
              _drawerItem(context, "Hola Mundo Incremental", const HolaMundoIncremental()),
              _drawerItem(context, "Formulario de Registro", const RegistroScreen()),
              const Divider(color: Colors.black),
              _drawerItem(context, "Juego: Piedra, Papel o Tijera", const RPSGame()),
            ],
          ),
        ),
      ),
      body: const Center(
        child: Text(
          "Selecciona una opción del Drawer",
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
    );
  }

  ListTile _drawerItem(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.black)),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }
}
