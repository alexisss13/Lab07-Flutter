import 'package:flutter/material.dart';
import 'package:flutter_lab7/screens/screen1.dart';
import 'package:flutter_lab7/screens/screen2.dart';
import 'package:flutter_lab7/screens/screen3.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final opciones = const [
      {'titulo': 'Ir a Pantalla 1', 'ruta': Screen1()},
      {'titulo': 'Ir a Pantalla 2', 'ruta': Screen2()},
      {'titulo': 'Ir a Pantalla 3', 'ruta': Screen3()},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Menú Principal')),
      body: ListView.builder(
        itemCount: opciones.length,
        itemBuilder: (context, index) {
          final opcion = opciones[index];
          return ListTile(
            title: Text(opcion['titulo'] as String),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => opcion['ruta'] as Widget),
              );
            },
          );
        },
      ),
    );
  }
}
