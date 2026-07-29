import 'package:flutter/material.dart';

// Importa a primeira tela
import 'tela_inicial.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      // Define a primeira tela do aplicativo
      home: TelaInicial(),
    );
  }
}