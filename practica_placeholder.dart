import 'package:flutter/material.dart';

class PracticaPlaceholder extends StatelessWidget {
  final int numero;
  const PracticaPlaceholder({super.key, required this.numero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Práctica $numero")),
      body: Center(
        child: Text(
          "Pantalla de Práctica $numero",
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
