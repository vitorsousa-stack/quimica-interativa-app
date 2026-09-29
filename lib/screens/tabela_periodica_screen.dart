import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/elemento.dart';
import '../widgets/elemento_card.dart';

class TabelaPeriodicaScreen extends StatefulWidget {
  const TabelaPeriodicaScreen({super.key});

  @override
  State<TabelaPeriodicaScreen> createState() => _TabelaPeriodicaScreenState();
}

class _TabelaPeriodicaScreenState extends State<TabelaPeriodicaScreen> {
  List<Elemento> elementos = Elemento.getElementos();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredElementos = elementos.where((elemento) {
      return elemento.nome.toLowerCase().contains(searchQuery.toLowerCase()) ||
          elemento.simbolo.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabela Periódica'),
        backgroundColor: const Color(0xFF1A237E),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.magnifyingGlass),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ElementoSearchDelegate(elementos),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Buscar elemento...',
                  border: InputBorder.none,
                  icon: Icon(FontAwesomeIcons.magnifyingGlass, size: 18),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegenda('Metais', const Color(0xFFFADBD8)),
                _buildLegenda('Não-metais', const Color(0xFFD5D8DC)),
                _buildLegenda('Gases Nobres', const Color(0xFFD4E6F1)),
                _buildLegenda('Halogênios', const Color(0xFFF9E79F)),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
                childAspectRatio: 0.9,
              ),
              itemCount: filteredElementos.length,
              itemBuilder: (context, index) {
                final elemento = filteredElementos[index];
                return ElementoCard(
                  elemento: elemento,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/detalhes',
                      arguments: elemento,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegenda(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: Colors.grey[300]!),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }
}

class ElementoSearchDelegate extends SearchDelegate<String> {
  final List<Elemento> elementos;

  ElementoSearchDelegate(this.elementos);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = elementos.where((elemento) {
      return elemento.nome.toLowerCase().contains(query.toLowerCase()) ||
          elemento.simbolo.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final elemento = results[index];
        return ListTile(
          title: Text('${elemento.simbolo} - ${elemento.nome}'),
          subtitle: Text('Nº atômico: ${elemento.numeroAtomico}'),
          onTap: () {
            close(context, '');
            Navigator.pushNamed(
              context,
              '/detalhes',
              arguments: elemento,
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = elementos.where((elemento) {
      return elemento.nome.toLowerCase().contains(query.toLowerCase()) ||
          elemento.simbolo.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final elemento = results[index];
        return ListTile(
          title: Text('${elemento.simbolo} - ${elemento.nome}'),
          subtitle: Text('Nº atômico: ${elemento.numeroAtomico}'),
          onTap: () {
            close(context, '');
            Navigator.pushNamed(
              context,
              '/detalhes',
              arguments: elemento,
            );
          },
        );
      },
    );
  }
}