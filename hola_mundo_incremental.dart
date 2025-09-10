import 'package:flutter/material.dart';

class HolaMundoIncremental extends StatefulWidget {
  const HolaMundoIncremental({super.key});

  @override
  State<HolaMundoIncremental> createState() => _HolaMundoIncrementalState();
}

class _HolaMundoIncrementalState extends State<HolaMundoIncremental> {
  int contador = 0;
  final List<String> mensajes = [];

  void incrementar() {
    if (contador < 10) {
      setState(() {
        contador++;
        mensajes.add("Hola Mundo $contador");
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ya llegaste a 10 Hola Mundo")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hola Mundo Incremental")),
      body: ListView.builder(
        itemCount: mensajes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Center(
              child: Text(
                mensajes[index],
                style: const TextStyle(fontSize: 22),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: incrementar,
        child: const Icon(Icons.add),
      ),
    );
  }
}
