import 'package:flutter/material.dart';

class HistoricoCandidaturasPage extends StatelessWidget {
  const HistoricoCandidaturasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> candidaturas = [
      {
        "titulo": "Desenvolvedor Flutter",
        "empresa": "Tech Solutions",
        "status": "Em Análise",
      },
      {
        "titulo": "Designer UI/UX",
        "empresa": "Creative Agency",
        "status": "Rejeitado",
      },
      {
        "titulo": "Estágio em Análise de Dados",
        "empresa": "Data Insights",
        "status": "Aprovado",
      },
    ];

    Color _getStatusColor(String status) {
      switch (status) {
        case 'Aprovado':
          return Colors.green;
        case 'Rejeitado':
          return Colors.red;
        default:
          return Colors.orange;
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Histórico de Candidaturas")),
      body: candidaturas.isEmpty
          ? const Center(
              child: Text(
                "Você ainda não se candidatou a nenhuma vaga.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: candidaturas.length,
              itemBuilder: (context, index) {
                final candidatura = candidaturas[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.work, color: Colors.blue),
                    title: Text(candidatura["titulo"]!),
                    subtitle: Text(candidatura["empresa"]!),
                    trailing: Chip(
                      label: Text(candidatura["status"]!),
                      backgroundColor: _getStatusColor(
                        candidatura["status"]!,
                      ).withOpacity(0.2),
                      labelStyle: TextStyle(
                        color: _getStatusColor(candidatura["status"]!),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }
}
