import 'package:flutter/material.dart';

// Importa a segunda tela
import 'tela_confirmacao.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {

  // Controllers para capturar o texto digitado
  final TextEditingController hotelController =
      TextEditingController();

  final TextEditingController diariasController =
      TextEditingController();

  // Método para abrir a segunda tela
  void abrirSegundaTela(BuildContext context) {

    Navigator.push(
      context,

      MaterialPageRoute(

        // Envia os dados para a próxima tela
        builder: (context) => TelaConfirmacao(
          hotel: hotelController.text,
          diarias: diariasController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reserva de Hotel"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: hotelController,

              decoration: const InputDecoration(
                labelText: "Nome do Hotel",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: diariasController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Quantidade de Diárias",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                abrirSegundaTela(context);
              },

              child: const Text("Continuar"),
            ),
          ],
        ),
      ),
    );
  }
}