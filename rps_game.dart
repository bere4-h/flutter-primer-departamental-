import 'dart:math';
import 'package:flutter/material.dart';

class RPSGame extends StatefulWidget {
  const RPSGame({super.key});

  @override
  State<RPSGame> createState() => _RPSGameState();
}

class _RPSGameState extends State<RPSGame> {
  final List<String> opciones = ["Piedra", "Papel", "Tijera"];
  String usuario = "";
  String dispositivo = "";
  String mensaje = "";
  int puntajeUsuario = 0;
  int puntajeDispositivo = 0;

  void jugar(String eleccionUsuario) {
    final rand = Random();
    final eleccionDispositivo = opciones[rand.nextInt(3)];

    String resultado = "";
    if (eleccionUsuario == eleccionDispositivo) {
      resultado = "¡Empate!";
    } else if ((eleccionUsuario == "Piedra" && eleccionDispositivo == "Tijera") ||
        (eleccionUsuario == "Papel" && eleccionDispositivo == "Piedra") ||
        (eleccionUsuario == "Tijera" && eleccionDispositivo == "Papel")) {
      resultado = "¡Ganaste!";
      puntajeUsuario++;
    } else {
      resultado = "¡Perdiste!";
      puntajeDispositivo++;
    }

    setState(() {
      usuario = eleccionUsuario;
      dispositivo = eleccionDispositivo;
      mensaje = resultado;
    });
  }

  void reiniciar() {
    setState(() {
      usuario = "";
      dispositivo = "";
      mensaje = "";
      puntajeUsuario = 0;
      puntajeDispositivo = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Piedra, Papel o Tijera", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.purpleAccent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.pinkAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Usuario: $puntajeUsuario  -  App: $puntajeDispositivo",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                mensaje.isEmpty
                    ? "Elige tu jugada"
                    : "Elegiste $usuario\nApp eligió $dispositivo\n$mensaje",
                style: const TextStyle(fontSize: 20, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: opciones.map((opc) {
                return ElevatedButton(
                  onPressed: () => jugar(opc),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade200,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: Text(opc, style: const TextStyle(fontSize: 18, color: Colors.black)),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: reiniciar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade300,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              ),
              child: const Text(
                "Reiniciar marcador",
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

