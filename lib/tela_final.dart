import 'package:flutter/material.dart';

class TelaFinal extends StatelessWidget {

  // Variáveis que receberão os dados
  final String hotel;
  final String diarias;

  const TelaFinal({
    super.key,
    required this.hotel,
    required this.diarias,
  });

  // Método para voltar à tela anterior
  void voltar(BuildContext context) {

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reserva Confirmada"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 90,
            ),

            const SizedBox(height: 20),

            const Text(
              "Reserva realizada com sucesso!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Hotel: $hotel",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text(
              "Diárias: $diarias",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                voltar(context);
              },

              child: const Text("FECHAR"),
            ),
          ],
        ),
      ),
    );
  }
}