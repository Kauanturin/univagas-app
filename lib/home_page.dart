import 'package:flutter/material.dart';
import 'detalhe_vaga_page.dart';

class Vaga {
  final String titulo;
  final String empresa;
  final String localizacao;
  final String salario;
  final String descricao;
  final String modalidade;
  bool isSaved;

  Vaga({
    required this.titulo,
    required this.empresa,
    required this.localizacao,
    required this.salario,
    required this.descricao,
    required this.modalidade,
    this.isSaved = false,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Vaga> vagas = [
    Vaga(
      titulo: 'Desenvolvedor Flutter',
      empresa: 'Tech Solutions',
      localizacao: 'São Paulo - SP',
      salario: 'R\$ 6.000,00',
      descricao:
          'Estamos procurando um desenvolvedor Flutter com experiência em aplicativos multiplataforma. O candidato ideal deve ter conhecimento em Dart, Flutter, e integração com APIs RESTful.',
      modalidade: 'Híbrido',
    ),
    Vaga(
      titulo: 'Designer UI/UX',
      empresa: 'Creative Agency',
      localizacao: 'Rio de Janeiro - RJ',
      salario: 'R\$ 4.500,00',
      descricao:
          'Procuramos designer criativo com experiência em prototipagem e ferramentas Figma/Adobe XD. O profissional será responsável por criar interfaces intuitivas e agradáveis para nossos produtos digitais.',
      modalidade: 'Presencial',
    ),
    Vaga(
      titulo: 'Estágio em Análise de Dados',
      empresa: 'Data Insights',
      localizacao: 'Belo Horizonte - MG',
      salario: 'R\$ 1.800,00',
      descricao:
          'Oportunidade de estágio para estudantes de ciência da computação ou engenharia. Atuará com análise de grandes volumes de dados e ferramentas de BI.',
      modalidade: 'Presencial',
    ),
    Vaga(
      titulo: 'Analista de Marketing Digital',
      empresa: 'Mkt Genial',
      localizacao: 'Remoto',
      salario: 'R\$ 3.500,00',
      descricao:
          'Vaga para analista de marketing digital com experiência em SEO, SEM e mídias sociais.',
      modalidade: 'Remoto',
    ),
  ];

  List<Vaga> _filteredVagas = [];
  final TextEditingController _searchController = TextEditingController();

  // Estado dos filtros
  String _selectedModalidade = 'Todas';
  final List<String> modalidades = ['Todas', 'Presencial', 'Remoto', 'Híbrido'];

  @override
  void initState() {
    super.initState();
    _filteredVagas = List.from(vagas);
    _searchController.addListener(_filterVagas);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterVagas);
    _searchController.dispose();
    super.dispose();
  }

  void _filterVagas() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredVagas = vagas.where((vaga) {
        final matchesQuery =
            vaga.titulo.toLowerCase().contains(query) ||
            vaga.empresa.toLowerCase().contains(query) ||
            vaga.localizacao.toLowerCase().contains(query) ||
            vaga.descricao.toLowerCase().contains(query);

        final matchesFilter =
            _selectedModalidade == 'Todas' ||
            vaga.modalidade == _selectedModalidade;

        return matchesQuery && matchesFilter;
      }).toList();
    });
  }

  void _showFilterOptions(BuildContext context) {
    String tempSelectedModalidade = _selectedModalidade;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter modalState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.5,
              minChildSize: 0.3,
              maxChildSize: 0.9,
              expand: false,
              builder: (_, controller) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Filtrar Vagas",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[800],
                            ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Modalidade",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: modalidades.map((modalidade) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(modalidade),
                              selected: tempSelectedModalidade == modalidade,
                              onSelected: (bool selected) {
                                modalState(() {
                                  tempSelectedModalidade = selected
                                      ? modalidade
                                      : 'Todas';
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedModalidade = tempSelectedModalidade;
                              _filterVagas();
                            });
                            Navigator.pop(context);
                          },
                          child: const Text("Aplicar Filtros"),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vagas Disponíveis"),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            tooltip: "Filtrar Vagas",
            onPressed: () => _showFilterOptions(context),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Pesquisar vagas...",
                prefixIcon: const Icon(Icons.search, color: Colors.blueGrey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16,
                ),
              ),
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ),
      ),
      body: _filteredVagas.isEmpty
          ? const Center(
              child: Text(
                "Nenhuma vaga encontrada.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredVagas.length,
              itemBuilder: (context, index) {
                final vaga = _filteredVagas[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.work, color: Colors.white),
                    ),
                    title: Text(
                      vaga.titulo,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(vaga.empresa),
                        Text("${vaga.localizacao} • ${vaga.modalidade}"),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        vaga.isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: vaga.isSaved ? Colors.blue[800] : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          vaga.isSaved = !vaga.isSaved;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              vaga.isSaved
                                  ? "Vaga salva!"
                                  : "Vaga removida dos salvos.",
                            ),
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetalheVagaPage(
                            titulo: vaga.titulo,
                            empresa: vaga.empresa,
                            localizacao: vaga.localizacao,
                            salario: vaga.salario,
                            descricao: vaga.descricao,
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
