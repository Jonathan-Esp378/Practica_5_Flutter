import 'package:flutter/material.dart';
import 'practica3.dart';
import 'practica4.dart';
import 'Formulario.dart';
import 'juego.dart'; // 👈 importamos el juego

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prácticas Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenu(),
    );
  }
}

// 🔹 Drawer reutilizable
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.red),
            child: Text(
              "Menú de prácticas",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.format_align_center),
            title: const Text("Formulario"),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Formulario()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.looks_3),
            title: const Text("Práctica 3"),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Practica3()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.looks_4),
            title: const Text("Práctica 4"),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Practica4()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.sports_esports),
            title: const Text("Juego: Piedra, Papel o Tijera"),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const JuegoRPS()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Inicio"),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainMenu()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// 🔹 Pantalla principal con Drawer
class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prácticas Flutter')),
      drawer: const AppDrawer(), // 👈 aquí agregamos el Drawer
      body: const Center(
        child: Text(
          "Bienvenido a las prácticas de Flutter.\nAbre el menú para navegar.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
