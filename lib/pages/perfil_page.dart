// pages/perfil_page.dart
import 'package:flutter/material.dart';
import 'package:univagas/pages/curriculo_builder_page.dart';
import 'historico_candidaturas_page.dart';
import 'editar_perfil_page.dart';

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends State<PerfilPage> {
  bool _hasResume = true;
  String _resumeFileName = 'meu_curriculo_2025.pdf';

  void _uploadResume() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _hasResume = true;
      _resumeFileName = 'meu_curriculo_2025.pdf';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Currículo enviado com sucesso! 🎉")),
    );
  }

  void _viewResume() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Visualizando currículo: $_resumeFileName")),
    );
  }

  String nome = "Kauan Turin";
  String email = "kauan@email.com";
  String telefone = "(45) 99999-9999";
  String localizacao = "São Miguel do Iguaçu        , PR";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Perfil"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: "Editar Perfil",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditarPerfilPage(
                    nome: nome,
                    email: email,
                    telefone: telefone,
                    localizacao: localizacao,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(
              nome,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              email,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 30),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.blue),
              title: const Text("Histórico de Candidaturas"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoricoCandidaturasPage(),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.blue),
              title: const Text("Localização"),
              subtitle: Text(localizacao),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.blue),
              title: const Text("Telefone"),
              subtitle: Text(telefone),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.description, color: Colors.blue),
              title: const Text("Currículo"),
              subtitle: const Text(
                "Gerar ou Editar seu currículo VagasUni",
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Nova ação: Navegar para o CV Builder
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CurriculoBuilderPage(),
                  ),
                );
              },
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              icon: const Icon(Icons.logout),
              label: const Text("Sair"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
