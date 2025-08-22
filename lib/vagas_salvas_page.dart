import 'package:flutter/material.dart';

class VagasSalvasPage extends StatelessWidget {
  const VagasSalvasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vagasSalvas = [
      {"titulo": "Estágio em TI", "empresa": "Tech Solutions"},
      {"titulo": "Analista de Marketing", "empresa": "MarketUp"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Vagas Salvas")),
      body: vagasSalvas.isEmpty
          ? const Center(
              child: Text(
                "Nenhuma vaga salva ainda.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: vagasSalvas.length,
              itemBuilder: (context, index) {
                final vaga = vagasSalvas[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(vaga["titulo"]!),
                    subtitle: Text(vaga["empresa"]!),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Vaga removida!")),
                        );
                      },
                    ),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }
}
