import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const Color azulPrincipal = Color(0xFF1A237E);
const Color azulSecundario = Color(0xFF3949AB);
const Color azulClaro = Color(0xFF42A5F5);

void main() {
  runApp(const QuimicaInterativaApp());
}

class QuimicaInterativaApp extends StatelessWidget {
  const QuimicaInterativaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Química Interativa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: azulPrincipal,
          primary: azulPrincipal,
          secondary: azulClaro,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: azulPrincipal,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================
// MODELO DO ELEMENTO
// ============================================================

class Elemento {
  final String simbolo;
  final String nome;
  final int numeroAtomico;
  final double massaAtomica;
  final String familia;
  final int periodo;
  final String configuracao;
  final String estado;
  final String categoria;

  const Elemento({
    required this.simbolo,
    required this.nome,
    required this.numeroAtomico,
    required this.massaAtomica,
    required this.familia,
    required this.periodo,
    required this.configuracao,
    required this.estado,
    required this.categoria,
  });

  static List<Elemento> getElementos() {
    return const [
      Elemento(
        simbolo: 'H',
        nome: 'Hidrogênio',
        numeroAtomico: 1,
        massaAtomica: 1.008,
        familia: 'Não-metal',
        periodo: 1,
        configuracao: '1s¹',
        estado: 'Gasoso',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'He',
        nome: 'Hélio',
        numeroAtomico: 2,
        massaAtomica: 4.003,
        familia: 'Gás Nobre',
        periodo: 1,
        configuracao: '1s²',
        estado: 'Gasoso',
        categoria: 'Gás Nobre',
      ),
      Elemento(
        simbolo: 'Li',
        nome: 'Lítio',
        numeroAtomico: 3,
        massaAtomica: 6.941,
        familia: 'Metal Alcalino',
        periodo: 2,
        configuracao: '[He] 2s¹',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'Be',
        nome: 'Berílio',
        numeroAtomico: 4,
        massaAtomica: 9.012,
        familia: 'Metal Alcalino Terroso',
        periodo: 2,
        configuracao: '[He] 2s²',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'B',
        nome: 'Boro',
        numeroAtomico: 5,
        massaAtomica: 10.81,
        familia: 'Semimetal',
        periodo: 2,
        configuracao: '[He] 2s² 2p¹',
        estado: 'Sólido',
        categoria: 'Semimetal',
      ),
      Elemento(
        simbolo: 'C',
        nome: 'Carbono',
        numeroAtomico: 6,
        massaAtomica: 12.011,
        familia: 'Não-metal',
        periodo: 2,
        configuracao: '[He] 2s² 2p²',
        estado: 'Sólido',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'N',
        nome: 'Nitrogênio',
        numeroAtomico: 7,
        massaAtomica: 14.007,
        familia: 'Não-metal',
        periodo: 2,
        configuracao: '[He] 2s² 2p³',
        estado: 'Gasoso',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'O',
        nome: 'Oxigênio',
        numeroAtomico: 8,
        massaAtomica: 15.999,
        familia: 'Não-metal',
        periodo: 2,
        configuracao: '[He] 2s² 2p⁴',
        estado: 'Gasoso',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'F',
        nome: 'Flúor',
        numeroAtomico: 9,
        massaAtomica: 18.998,
        familia: 'Halogênio',
        periodo: 2,
        configuracao: '[He] 2s² 2p⁵',
        estado: 'Gasoso',
        categoria: 'Halogênio',
      ),
      Elemento(
        simbolo: 'Ne',
        nome: 'Neônio',
        numeroAtomico: 10,
        massaAtomica: 20.180,
        familia: 'Gás Nobre',
        periodo: 2,
        configuracao: '[He] 2s² 2p⁶',
        estado: 'Gasoso',
        categoria: 'Gás Nobre',
      ),
      Elemento(
        simbolo: 'Na',
        nome: 'Sódio',
        numeroAtomico: 11,
        massaAtomica: 22.990,
        familia: 'Metal Alcalino',
        periodo: 3,
        configuracao: '[Ne] 3s¹',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'Mg',
        nome: 'Magnésio',
        numeroAtomico: 12,
        massaAtomica: 24.305,
        familia: 'Metal Alcalino Terroso',
        periodo: 3,
        configuracao: '[Ne] 3s²',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'Al',
        nome: 'Alumínio',
        numeroAtomico: 13,
        massaAtomica: 26.982,
        familia: 'Metal',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p¹',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'Si',
        nome: 'Silício',
        numeroAtomico: 14,
        massaAtomica: 28.085,
        familia: 'Semimetal',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p²',
        estado: 'Sólido',
        categoria: 'Semimetal',
      ),
      Elemento(
        simbolo: 'P',
        nome: 'Fósforo',
        numeroAtomico: 15,
        massaAtomica: 30.974,
        familia: 'Não-metal',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p³',
        estado: 'Sólido',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'S',
        nome: 'Enxofre',
        numeroAtomico: 16,
        massaAtomica: 32.065,
        familia: 'Não-metal',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p⁴',
        estado: 'Sólido',
        categoria: 'Não-metal',
      ),
      Elemento(
        simbolo: 'Cl',
        nome: 'Cloro',
        numeroAtomico: 17,
        massaAtomica: 35.453,
        familia: 'Halogênio',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p⁵',
        estado: 'Gasoso',
        categoria: 'Halogênio',
      ),
      Elemento(
        simbolo: 'Ar',
        nome: 'Argônio',
        numeroAtomico: 18,
        massaAtomica: 39.948,
        familia: 'Gás Nobre',
        periodo: 3,
        configuracao: '[Ne] 3s² 3p⁶',
        estado: 'Gasoso',
        categoria: 'Gás Nobre',
      ),
      Elemento(
        simbolo: 'K',
        nome: 'Potássio',
        numeroAtomico: 19,
        massaAtomica: 39.098,
        familia: 'Metal Alcalino',
        periodo: 4,
        configuracao: '[Ar] 4s¹',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
      Elemento(
        simbolo: 'Ca',
        nome: 'Cálcio',
        numeroAtomico: 20,
        massaAtomica: 40.078,
        familia: 'Metal Alcalino Terroso',
        periodo: 4,
        configuracao: '[Ar] 4s²',
        estado: 'Sólido',
        categoria: 'Metal',
      ),
    ];
  }
}

// ============================================================
// HOME + NAVEGAÇÃO
// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _titulos = const [
    'Química Interativa',
    'Tabela Periódica',
    'Quiz Interativo',
    'Área de Estudo',
  ];

  void _selecionarTela(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _abrirIupac() async {
    final uri = Uri.parse(
      'https://iupac.org/what-we-do/periodic-table-of-elements/',
    );

    final abriu = await launchUrl(uri, mode: LaunchMode.platformDefault);

    if (!abriu && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível abrir a página da IUPAC.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeContent(onNavigate: _selecionarTela),
      const TabelaPeriodicaScreen(),
      const QuizInterativoScreen(),
      SimulacoesScreen(onAbrirIupac: _abrirIupac),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Sobre',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Química Interativa',
                applicationVersion: 'Protótipo 2.0',
                applicationIcon: const Icon(
                  Icons.science,
                  color: azulPrincipal,
                  size: 40,
                ),
                children: const [
                  Text(
                    'Aplicativo educacional para estudo de Química e da Tabela Periódica.',
                  ),
                ],
              );
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [azulPrincipal, azulClaro],
                  ),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.science,
                    color: azulPrincipal,
                    size: 34,
                  ),
                ),
                accountName: Text(
                  'Química Interativa',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                accountEmail: Text('Estude a Tabela Periódica'),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Início'),
                onTap: () {
                  Navigator.pop(context);
                  _selecionarTela(0);
                },
              ),
              ListTile(
                leading: const Icon(Icons.table_chart),
                title: const Text('Tabela Periódica'),
                onTap: () {
                  Navigator.pop(context);
                  _selecionarTela(1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.quiz),
                title: const Text('Quiz'),
                onTap: () {
                  Navigator.pop(context);
                  _selecionarTela(2);
                },
              ),
              ListTile(
                leading: const Icon(Icons.school),
                title: const Text('Área de estudo'),
                onTap: () {
                  Navigator.pop(context);
                  _selecionarTela(3);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.open_in_new),
                title: const Text('Consultar IUPAC'),
                subtitle: const Text('Abrir fonte externa'),
                onTap: () {
                  Navigator.pop(context);
                  _abrirIupac();
                },
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Protótipo educacional • Flutter',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _selecionarTela,
        type: BottomNavigationBarType.fixed,
        backgroundColor: azulPrincipal,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.table_chart),
            label: 'Tabela',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Estudar',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TELA INICIAL
// ============================================================

class HomeContent extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const HomeContent({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            azulPrincipal,
            azulSecundario,
            azulClaro,
          ],
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.science,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Química Interativa',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Aprenda, pesquise e teste seus conhecimentos',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 35),
              const Text(
                'O que você quer estudar?',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 18),
              _MenuCard(
                icon: Icons.table_chart,
                title: 'Tabela Periódica',
                subtitle: 'Pesquise elementos por nome, símbolo e categoria',
                color: Colors.blue,
                onTap: () => onNavigate(1),
              ),
              const SizedBox(height: 14),
              _MenuCard(
                icon: Icons.quiz,
                title: 'Quiz Interativo',
                subtitle: 'Responda perguntas e veja sua pontuação',
                color: Colors.red,
                onTap: () => onNavigate(2),
              ),
              const SizedBox(height: 14),
              _MenuCard(
                icon: Icons.school,
                title: 'Área de Estudo',
                subtitle: 'Dicas, explicações e fonte externa',
                color: Colors.green,
                onTap: () => onNavigate(3),
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: Colors.amber,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Dica: use a busca da tabela para localizar rapidamente um elemento.',
                        style: TextStyle(
                          color: Colors.white,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: azulPrincipal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// TABELA PERIÓDICA COM BUSCA E FILTRO
// ============================================================

class TabelaPeriodicaScreen extends StatefulWidget {
  const TabelaPeriodicaScreen({super.key});

  @override
  State<TabelaPeriodicaScreen> createState() =>
      _TabelaPeriodicaScreenState();
}

class _TabelaPeriodicaScreenState extends State<TabelaPeriodicaScreen> {
  final List<Elemento> _todos = Elemento.getElementos();
  final TextEditingController _controllerBusca = TextEditingController();

  String _busca = '';
  String _categoria = 'Todas';

  final List<String> _categorias = const [
    'Todas',
    'Metal',
    'Não-metal',
    'Semimetal',
    'Halogênio',
    'Gás Nobre',
  ];

  @override
  void dispose() {
    _controllerBusca.dispose();
    super.dispose();
  }

  List<Elemento> get _filtrados {
    final texto = _busca.trim().toLowerCase();

    return _todos.where((elemento) {
      final correspondeBusca = texto.isEmpty ||
          elemento.nome.toLowerCase().contains(texto) ||
          elemento.simbolo.toLowerCase().contains(texto) ||
          elemento.numeroAtomico.toString() == texto;

      final correspondeCategoria =
          _categoria == 'Todas' || elemento.categoria == _categoria;

      return correspondeBusca && correspondeCategoria;
    }).toList();
  }

  Color _corCategoria(String categoria) {
    switch (categoria) {
      case 'Metal':
        return const Color(0xFFE57373);
      case 'Não-metal':
        return const Color(0xFF90A4AE);
      case 'Gás Nobre':
        return const Color(0xFF64B5F6);
      case 'Halogênio':
        return const Color(0xFFFFD54F);
      case 'Semimetal':
        return const Color(0xFF81C784);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final elementos = _filtrados;

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Column(
            children: [
              TextField(
                controller: _controllerBusca,
                onChanged: (valor) {
                  setState(() {
                    _busca = valor;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Buscar por nome, símbolo ou nº atômico',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _busca.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Limpar',
                          onPressed: () {
                            _controllerBusca.clear();
                            setState(() {
                              _busca = '';
                            });
                            FocusScope.of(context).unfocus();
                          },
                          icon: const Icon(Icons.close),
                        ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.filter_alt_outlined,
                    color: azulPrincipal,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Categoria:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _categoria,
                      items: _categorias
                          .map(
                            (categoria) => DropdownMenuItem(
                              value: categoria,
                              child: Text(categoria),
                            ),
                          )
                          .toList(),
                      onChanged: (valor) {
                        if (valor == null) return;
                        setState(() {
                          _categoria = valor;
                        });
                      },
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${elementos.length} elemento(s) encontrado(s)',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: elementos.isEmpty
              ? const Center(
                  child: Text(
                    'Nenhum elemento encontrado.',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    int colunas = 4;
                    if (constraints.maxWidth >= 900) {
                      colunas = 8;
                    } else if (constraints.maxWidth >= 600) {
                      colunas = 6;
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.all(10),
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: colunas,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: elementos.length,
                      itemBuilder: (context, index) {
                        final elemento = elementos[index];
                        final cor = _corCategoria(elemento.categoria);

                        return Card(
                          elevation: 2,
                          color: cor.withOpacity(0.16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: cor,
                              width: 1.5,
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetalhesElementoScreen(
                                    elemento: elemento,
                                    cor: cor,
                                  ),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    elemento.numeroAtomico.toString(),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    elemento.simbolo,
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                      color: azulPrincipal,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    elemento.nome,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ============================================================
// DETALHES DO ELEMENTO
// ============================================================

class DetalhesElementoScreen extends StatefulWidget {
  final Elemento elemento;
  final Color cor;

  const DetalhesElementoScreen({
    super.key,
    required this.elemento,
    required this.cor,
  });

  @override
  State<DetalhesElementoScreen> createState() =>
      _DetalhesElementoScreenState();
}

class _DetalhesElementoScreenState extends State<DetalhesElementoScreen> {
  bool _marcadoParaRevisao = false;

  @override
  Widget build(BuildContext context) {
    final elemento = widget.elemento;

    return Scaffold(
      appBar: AppBar(
        title: Text('${elemento.simbolo} • ${elemento.nome}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  azulPrincipal,
                  azulSecundario,
                  widget.cor,
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    elemento.simbolo,
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: azulPrincipal,
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        elemento.nome,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Número atômico ${elemento.numeroAtomico}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      Text(
                        elemento.categoria,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _InfoCard(
            titulo: 'Informações do elemento',
            icone: Icons.info_outline,
            children: [
              _linha('Nome', elemento.nome),
              _linha('Número atômico', elemento.numeroAtomico.toString()),
              _linha('Massa atômica', '${elemento.massaAtomica} u'),
              _linha('Família', elemento.familia),
              _linha('Período', elemento.periodo.toString()),
              _linha('Estado físico', elemento.estado),
              _linha('Categoria', elemento.categoria),
            ],
          ),
          const SizedBox(height: 14),
          _InfoCard(
            titulo: 'Configuração eletrônica',
            icone: Icons.hub_outlined,
            children: [
              SelectableText(
                elemento.configuracao,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: azulPrincipal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _marcadoParaRevisao = !_marcadoParaRevisao;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _marcadoParaRevisao
                        ? '${elemento.nome} marcado para revisão.'
                        : '${elemento.nome} removido da revisão.',
                  ),
                ),
              );
            },
            icon: Icon(
              _marcadoParaRevisao ? Icons.bookmark : Icons.bookmark_border,
            ),
            label: Text(
              _marcadoParaRevisao
                  ? 'Marcado para revisão'
                  : 'Marcar para revisão',
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Dica de estudo'),
                    content: Text(
                      'Observe o símbolo ${elemento.simbolo}, o número atômico '
                      '${elemento.numeroAtomico}, a família ${elemento.familia} '
                      'e a configuração eletrônica ${elemento.configuracao}.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Fechar'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: const Icon(Icons.lightbulb_outline),
            label: const Text('Ver dica de estudo'),
          ),
        ],
      ),
    );
  }

  Widget _linha(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              '$titulo:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: azulPrincipal,
              ),
            ),
          ),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String titulo;
  final IconData icone;
  final List<Widget> children;

  const _InfoCard({
    required this.titulo,
    required this.icone,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icone, color: azulPrincipal),
                const SizedBox(width: 8),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: azulPrincipal,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            ...children,
          ],
        ),
      ),
    );
  }
}

// ============================================================
// QUIZ INTERATIVO
// ============================================================

class PerguntaQuiz {
  final String pergunta;
  final List<String> opcoes;
  final int respostaCorreta;

  const PerguntaQuiz({
    required this.pergunta,
    required this.opcoes,
    required this.respostaCorreta,
  });
}

class QuizInterativoScreen extends StatefulWidget {
  const QuizInterativoScreen({super.key});

  @override
  State<QuizInterativoScreen> createState() =>
      _QuizInterativoScreenState();
}

class _QuizInterativoScreenState extends State<QuizInterativoScreen> {
  final List<PerguntaQuiz> _perguntas = const [
    PerguntaQuiz(
      pergunta: 'Qual é o símbolo químico do Oxigênio?',
      opcoes: ['Ox', 'O', 'Og', 'Oi'],
      respostaCorreta: 1,
    ),
    PerguntaQuiz(
      pergunta: 'Qual elemento possui número atômico 1?',
      opcoes: ['Hélio', 'Carbono', 'Hidrogênio', 'Oxigênio'],
      respostaCorreta: 2,
    ),
    PerguntaQuiz(
      pergunta: 'Qual destes é um gás nobre?',
      opcoes: ['Sódio', 'Neônio', 'Cloro', 'Cálcio'],
      respostaCorreta: 1,
    ),
    PerguntaQuiz(
      pergunta: 'Qual é o símbolo do Sódio?',
      opcoes: ['S', 'So', 'Sd', 'Na'],
      respostaCorreta: 3,
    ),
    PerguntaQuiz(
      pergunta: 'O Cloro pertence a qual categoria?',
      opcoes: ['Halogênio', 'Gás Nobre', 'Semimetal', 'Metal Alcalino'],
      respostaCorreta: 0,
    ),
  ];

  int _indice = 0;
  int? _selecionada;
  int _pontos = 0;

  void _confirmar() {
    if (_selecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione uma alternativa antes de continuar.'),
        ),
      );
      return;
    }

    if (_selecionada == _perguntas[_indice].respostaCorreta) {
      _pontos++;
    }

    if (_indice == _perguntas.length - 1) {
      _mostrarResultado();
      return;
    }

    setState(() {
      _indice++;
      _selecionada = null;
    });
  }

  void _mostrarResultado() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(
            Icons.emoji_events,
            size: 48,
            color: Colors.amber,
          ),
          title: const Text('Resultado'),
          content: Text(
            'Você acertou $_pontos de ${_perguntas.length} perguntas.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _indice = 0;
                  _selecionada = null;
                  _pontos = 0;
                });
              },
              child: const Text('Refazer quiz'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pergunta = _perguntas[_indice];
    final progresso = (_indice + 1) / _perguntas.length;

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          children: [
            const Icon(Icons.quiz, color: azulPrincipal),
            const SizedBox(width: 8),
            Text(
              'Pergunta ${_indice + 1} de ${_perguntas.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: azulPrincipal,
              ),
            ),
            const Spacer(),
            Text('Pontos: $_pontos'),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: progresso,
          minHeight: 8,
        ),
        const SizedBox(height: 25),
        Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              pergunta.pergunta,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: azulPrincipal,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(
          pergunta.opcoes.length,
          (index) {
            return Card(
              child: RadioListTile<int>(
                value: index,
                groupValue: _selecionada,
                title: Text(pergunta.opcoes[index]),
                onChanged: (valor) {
                  setState(() {
                    _selecionada = valor;
                  });
                },
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _confirmar,
          icon: const Icon(Icons.check),
          label: Text(
            _indice == _perguntas.length - 1
                ? 'Finalizar quiz'
                : 'Confirmar e continuar',
          ),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// ÁREA DE ESTUDO
// ============================================================

class SimulacoesScreen extends StatelessWidget {
  final Future<void> Function() onAbrirIupac;

  const SimulacoesScreen({
    super.key,
    required this.onAbrirIupac,
  });

  void _mostrarExplicacao(
    BuildContext context, {
    required String titulo,
    required String texto,
    required IconData icone,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          icon: Icon(icone, size: 42, color: azulPrincipal),
          title: Text(titulo),
          content: Text(texto),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Entendi'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'Recursos para estudar',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: azulPrincipal,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Use os cards abaixo para revisar conceitos e consultar uma fonte externa.',
          style: TextStyle(color: Colors.grey[700]),
        ),
        const SizedBox(height: 20),
        _EstudoCard(
          icon: Icons.table_chart,
          title: 'Organização da Tabela',
          description:
              'Relembre o significado de períodos, famílias e número atômico.',
          color: Colors.blue,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Organização da Tabela',
              icone: Icons.table_chart,
              texto:
                  'Os elementos são organizados em ordem crescente de número atômico. '
                  'As linhas horizontais são períodos e as colunas reúnem famílias '
                  'de elementos com propriedades relacionadas.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.bubble_chart,
          title: 'Ligação Iônica',
          description:
              'Veja uma explicação rápida sobre transferência de elétrons.',
          color: Colors.green,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Ligação Iônica',
              icone: Icons.bubble_chart,
              texto:
                  'Em uma ligação iônica ocorre transferência de elétrons, formando '
                  'íons positivos e negativos que se atraem eletricamente.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.straighten,
          title: 'Raio Atômico',
          description:
              'Revise a tendência periódica do tamanho dos átomos.',
          color: Colors.orange,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Raio Atômico',
              icone: Icons.straighten,
              texto:
                  'O raio atômico é uma medida relacionada ao tamanho do átomo. '
                  'Ele apresenta tendências ao longo dos períodos e famílias.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.open_in_new,
          title: 'Tabela Periódica da IUPAC',
          description:
              'Abra uma fonte externa para consultar a tabela periódica.',
          color: Colors.red,
          onTap: () {
            onAbrirIupac();
          },
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.blue[200]!),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb, color: Colors.blue),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Dica: consulte um elemento na tabela e depois faça o quiz '
                  'para testar se você memorizou as informações.',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EstudoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _EstudoCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: azulPrincipal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                title.contains('IUPAC')
                    ? Icons.open_in_new
                    : Icons.arrow_forward_ios,
                size: 18,
                color: color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
