// lib/pages/curriculo_builder_page.dart
import 'package:flutter/material.dart';

class CurriculoBuilderPage extends StatefulWidget {
  const CurriculoBuilderPage({super.key});

  @override
  State<CurriculoBuilderPage> createState() => _CurriculoBuilderPageState();
}

class _CurriculoBuilderPageState extends State<CurriculoBuilderPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKeyPessoal = GlobalKey<FormState>();
  final _formKeyFormacao = GlobalKey<FormState>();

  final TextEditingController _objetivoController = TextEditingController();
  final TextEditingController _instituicaoController = TextEditingController();
  final TextEditingController _cursoController = TextEditingController();

  List<String> _experiencias = [
    "Estágio na Empresa X (2023)",
    "Projeto Pessoal Y",
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _objetivoController.dispose();
    _instituicaoController.dispose();
    _cursoController.dispose();
    super.dispose();
  }

  Widget _buildSecaoPessoal() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKeyPessoal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Objetivo Profissional',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _objetivoController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText:
                    'Ex: Busco atuar como Desenvolvedor Flutter júnior...',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value!.isEmpty ? 'Campo obrigatório' : null,
            ),
            const SizedBox(height: 24),
            Text(
              'Contatos Adicionais',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'LinkedIn URL',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecaoFormacao() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKeyFormacao,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Formação Acadêmica',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _instituicaoController,
              decoration: const InputDecoration(
                labelText: 'Instituição',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value!.isEmpty ? 'Campo obrigatório' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cursoController,
              decoration: const InputDecoration(
                labelText: 'Curso',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value!.isEmpty ? 'Campo obrigatório' : null,
            ),
            const SizedBox(height: 24),
            Text(
              'Outros Cursos / Certificados',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecaoExperiencia() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Experiência Profissional',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ..._experiencias
              .map(
                (exp) => ListTile(
                  title: Text(exp),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {},
                  ),
                ),
              )
              .toList(),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text('Adicionar Experiência'),
          ),
          const SizedBox(height: 24),
          Text('Habilidades', style: Theme.of(context).textTheme.titleMedium),
          const Wrap(
            spacing: 8.0,
            children: [
              Chip(label: Text("Flutter")),
              Chip(label: Text("SQL")),
              Chip(label: Text("Comunicação")),
            ],
          ),
        ],
      ),
    );
  }

  void _salvarCurriculo() {
    if (_formKeyPessoal.currentState!.validate() &&
        _formKeyFormacao.currentState!.validate()) {
      // **AÇÃO REAL: ENVIAR DADOS PARA O ENDPOINT JAVA (POST /api/curriculos)**

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Currículo salvo com sucesso!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Construtor de Currículo"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.person), text: "Pessoal"),
            Tab(icon: Icon(Icons.school), text: "Formação"),
            Tab(icon: Icon(Icons.work), text: "Experiência"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSecaoPessoal(),
          _buildSecaoFormacao(),
          _buildSecaoExperiencia(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _salvarCurriculo,
        icon: const Icon(Icons.save),
        label: const Text("Salvar Currículo"),
        backgroundColor: Colors.green,
      ),
    );
  }
}
