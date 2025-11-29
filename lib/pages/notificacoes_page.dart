// lib/pages/notificacoes_page.dart

import 'package:flutter/material.dart';

class NotificacoesPage extends StatelessWidget {
  const NotificacoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Defina o tipo do Map explicitamente como Map<String, dynamic>
    //    para facilitar o tratamento de String e bool.
    final List<Map<String, dynamic>> notificacoes = [
      {
        'titulo': 'Nova Vaga Recomendada',
        'mensagem': 'Desenvolvedor Java na Empresa Z, confira!',
        'data': '1h atrás',
        'lida': false,
      },
      {
        'titulo': 'Status Atualizado',
        'mensagem': 'Sua candidatura para Designer UI/UX foi para Em Análise.',
        'data': 'Ontem',
        'lida': false,
      },
      {
        'titulo': 'Lembrete',
        'mensagem': 'Seu currículo precisa ser atualizado.',
        'data': '3 dias atrás',
        'lida': true,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Notificações")),
      body: ListView.builder(
        itemCount: notificacoes.length,
        itemBuilder: (context, index) {
          final notif = notificacoes[index];

          // O valor de 'lida' é inferido como Object, então fazemos um cast para bool
          final bool isUnread = (notif['lida'] as bool?) == false;

          return Card(
            color: isUnread ? Colors.blue.shade50 : Colors.white,
            elevation: 1,
            child: ListTile(
              leading: Icon(
                isUnread
                    ? Icons.notifications_active
                    : Icons.notifications_none,
                color: Colors.blue[800],
              ),
              title: Text(
                // 2. CORREÇÃO DA LINHA 50: Use 'as String' para confirmar o tipo
                notif['titulo']! as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                // Também adicionamos o cast nas outras strings para consistência
                "${notif['mensagem']! as String}\n${notif['data']! as String}",
              ),
              isThreeLine: true,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Ação para ${notif['titulo']! as String} implementada!",
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
