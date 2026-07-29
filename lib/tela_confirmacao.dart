import 'package:flutter/material.dart';

// Importa a terceira tela
import 'tela_final.dart';

class TelaConfirmacao extends StatelessWidget {

  // Variáveis que receberão os dados
  final String hotel;
  final String diarias;

  const TelaConfirmacao({
    super.key,
    required this.hotel,
    required this.diarias,
  });

  // Método para abrir a terceira tela
  void confirmarReserva(BuildContext context) {

    // Abre a terceira tela substituindo a tela atual
    Navigator.pushReplacement(
      context,

      MaterialPageRoute(

        // Envia os dados para a terceira tela
        builder: (context) => TelaFinal(
          hotel: hotel,
          diarias: diarias,
        ),
      ),
    );
  }

  // Método para voltar à tela anterior
  void corrigirReserva(BuildContext context) {

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmar Reserva"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Hotel: $hotel",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 15),

            Text(
              "Diárias: $diarias",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                confirmarReserva(context);
              },

              child: const Text("CONFIRMAR"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                corrigirReserva(context);
              },

              child: const Text("CORRIGIR"),
            ),
          ],
        ),
      ),
    );
  }
}