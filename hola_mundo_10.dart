import 'package:flutter/material.dart';

class HolaMundo10 extends StatelessWidget {
  const HolaMundo10({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hola Mundo 10 veces")),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return const ListTile(
            title: Center(
              child: Text(
                "Hola Mundo",
                style: TextStyle(fontSize: 22),
              ),
            ),
          );
        },
      ),
    );
  }
}
