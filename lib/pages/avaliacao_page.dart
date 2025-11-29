// lib/pages/avaliacao_page.dart
import 'package:flutter/material.dart';

class AvaliacaoPage extends StatefulWidget {
  final String empresa;
  const AvaliacaoPage({super.key, required this.empresa});

  @override
  State<AvaliacaoPage> createState() => _AvaliacaoPageState();
}

class _AvaliacaoPageState extends State<AvaliacaoPage> {
  double _rating = 3.0;
  final TextEditingController _comentarioController = TextEditingController();

  void _enviarAvaliacao() {
    // **AÇÃO REAL: ENVIAR DADOS PARA O ENDPOINT JAVA (POST /api/avaliacoes)**

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Obrigado por sua avaliação!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Avaliar ${widget.empresa}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Experiência Geral no Processo Seletivo",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 32,
                    ),
                    onPressed: () => setState(() => _rating = index + 1),
                  );
                }),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Comentários (Opcional)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _comentarioController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Compartilhe sua experiência...",
                border: OutlineInputBorder(),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _enviarAvaliacao,
                child: const Text("Enviar Avaliação"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
