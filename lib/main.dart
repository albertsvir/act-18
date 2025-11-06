import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Club Pingüi Login',
      home: const Inicio(),
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔵 Fondo Club Penguin
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://wallpapers.com/images/hd/adorable-club-penguin-village-kvnkualrzumqv0ao.jpg',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔷 Capa semitransparente para leer mejor el texto
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // ❄️ Contenido principal
          const Cuerpo(),
        ],
      ),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Titulo(),
            const CampoUser(),
            const CampoPass(),
            const SizedBox(height: 40.0),
            BotonEntrar(),
          ],
        ),
      ),
    );
  }
}

class Titulo extends StatelessWidget {
  const Titulo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      child: const Text(
        "Bienvenido a Club Pingüi 🐧",
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: 'Comic Sans MS',
          shadows: [
            Shadow(
              color: Colors.blueAccent,
              offset: Offset(2, 2),
              blurRadius: 5,
            ),
          ],
        ),
      ),
    );
  }
}

class CampoUser extends StatelessWidget {
  const CampoUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),
      child: TextField(
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: 'Nombre de pingüino',
          prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class CampoPass extends StatelessWidget {
  const CampoPass({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),
      child: TextField(
        obscureText: true,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: 'Contraseña de iglú',
          prefixIcon: const Icon(Icons.lock, color: Colors.blueAccent),
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

Widget BotonEntrar() {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.lightBlueAccent,
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30.0),
      ),
      elevation: 5,
    ),
    onPressed: () {},
    child: const Text(
      "Entrar al iglú 🧊",
      style: TextStyle(
        fontSize: 20,
        color: Colors.white,
        fontFamily: 'Comic Sans MS',
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
