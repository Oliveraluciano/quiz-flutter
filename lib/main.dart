import 'package:flutter/material.dart';
import 'home.dart';
import 'perguntas.dart';
import 'resultado.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'One Piece Quiz',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/perguntas': (context) => const Perguntas(),
        '/resultados': (context) => const Resultados(),
      },
    );
  }
}


