import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

// ============================================================================
// MODELO DO ELEMENTO (118 ELEMENTOS)
// ============================================================================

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
  final List<int> camadas;
  final String resumo;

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
    required this.camadas,
    required this.resumo,
  });

  static List<Elemento> getElementos() {
    // [Z, Símbolo, Nome, Massa, Família, Período, Config, Estado, Categoria, Camadas, Resumo]
    const rawData = <List<dynamic>>[
      [
        1,
        'H',
        'Hidrogênio',
        1.008,
        'Não-metal',
        1,
        '1s¹',
        'Gasoso',
        'Não-metal',
        [1],
        'Elemento mais leve e abundante do universo, essencial na água e nas estrelas.'
      ],
      [
        2,
        'He',
        'Hélio',
        4.003,
        'Gás Nobre',
        1,
        '1s²',
        'Gasoso',
        'Gás Nobre',
        [2],
        'Gás nobre inerte usado em balões, refrigeração criogênica e ressonância magnética.'
      ],
      [
        3,
        'Li',
        'Lítio',
        6.94,
        'Metal Alcalino',
        2,
        '[He] 2s¹',
        'Sólido',
        'Metal',
        [2, 1],
        'Metal mais leve; amplamente utilizado em baterias recarregáveis de celulares e carros.'
      ],
      [
        4,
        'Be',
        'Berílio',
        9.012,
        'Metal Alcalino Terroso',
        2,
        '[He] 2s²',
        'Sólido',
        'Metal',
        [2, 2],
        'Metal leve e rígido usado em ligas aeroespaciais e janelas de raios-X.'
      ],
      [
        5,
        'B',
        'Boro',
        10.81,
        'Semimetal',
        2,
        '[He] 2s² 2p¹',
        'Sólido',
        'Semimetal',
        [2, 3],
        'Usado na fabricação de vidro borossilicato, detergentes e semicondutores.'
      ],
      [
        6,
        'C',
        'Carbono',
        12.011,
        'Não-metal',
        2,
        '[He] 2s² 2p²',
        'Sólido',
        'Não-metal',
        [2, 4],
        'Base da química orgânica e de toda a vida na Terra; forma diamante e grafite.'
      ],
      [
        7,
        'N',
        'Nitrogênio',
        14.007,
        'Não-metal',
        2,
        '[He] 2s² 2p³',
        'Gasoso',
        'Não-metal',
        [2, 5],
        'Compõe cerca de 78% da atmosfera terrestre e é vital para proteínas e DNA.'
      ],
      [
        8,
        'O',
        'Oxigênio',
        15.999,
        'Não-metal',
        2,
        '[He] 2s² 2p⁴',
        'Gasoso',
        'Não-metal',
        [2, 6],
        'Indispensável para a respiração celular e processos de combustão.'
      ],
      [
        9,
        'F',
        'Flúor',
        18.998,
        'Halogênio',
        2,
        '[He] 2s² 2p⁵',
        'Gasoso',
        'Halogênio',
        [2, 7],
        'Elemento mais eletronegativo e reativo; usado na prevenção de cáries e no Teflon.'
      ],
      [
        10,
        'Ne',
        'Neônio',
        20.180,
        'Gás Nobre',
        2,
        '[He] 2s² 2p⁶',
        'Gasoso',
        'Gás Nobre',
        [2, 8],
        'Emite brilho avermelhado intenso quando submetido a descargas elétricas em letreiros.'
      ],
      [
        11,
        'Na',
        'Sódio',
        22.990,
        'Metal Alcalino',
        3,
        '[Ne] 3s¹',
        'Sólido',
        'Metal',
        [2, 8, 1],
        'Metal muito reativo que, combinado ao cloro, forma o sal de cozinha (NaCl).'
      ],
      [
        12,
        'Mg',
        'Magnésio',
        24.305,
        'Metal Alcalino Terroso',
        3,
        '[Ne] 3s²',
        'Sólido',
        'Metal',
        [2, 8, 2],
        'Essencial na clorofila das plantas e em ligas metálicas leves e resistentes.'
      ],
      [
        13,
        'Al',
        'Alumínio',
        26.982,
        'Metal Pós-transição',
        3,
        '[Ne] 3s² 3p¹',
        'Sólido',
        'Metal',
        [2, 8, 3],
        'Metal leve, resistente à corrosão e 100% reciclável, usado em latas e aviões.'
      ],
      [
        14,
        'Si',
        'Silício',
        28.085,
        'Semimetal',
        3,
        '[Ne] 3s² 3p²',
        'Sólido',
        'Semimetal',
        [2, 8, 4],
        'Principal matéria-prima dos microchips, computadores e painéis solares.'
      ],
      [
        15,
        'P',
        'Fósforo',
        30.974,
        'Não-metal',
        3,
        '[Ne] 3s² 3p³',
        'Sólido',
        'Não-metal',
        [2, 8, 5],
        'Fundamental para ossos, dentes, fertilizantes agrícolas e transferência de energia (ATP).'
      ],
      [
        16,
        'S',
        'Enxofre',
        32.06,
        'Não-metal',
        3,
        '[Ne] 3s² 3p⁴',
        'Sólido',
        'Não-metal',
        [2, 8, 6],
        'Usado na produção de ácido sulfúrico, vulcanização de borracha e pólvora.'
      ],
      [
        17,
        'Cl',
        'Cloro',
        35.45,
        'Halogênio',
        3,
        '[Ne] 3s² 3p⁵',
        'Gasoso',
        'Halogênio',
        [2, 8, 7],
        'Amplamente utilizado no tratamento de água potável, piscinas e produção de PVC.'
      ],
      [
        18,
        'Ar',
        'Argônio',
        39.948,
        'Gás Nobre',
        3,
        '[Ne] 3s² 3p⁶',
        'Gasoso',
        'Gás Nobre',
        [2, 8, 8],
        'Gás nobre mais abundante na atmosfera; protege filamentos de lâmpadas e soldas.'
      ],
      [
        19,
        'K',
        'Potássio',
        39.098,
        'Metal Alcalino',
        4,
        '[Ar] 4s¹',
        'Sólido',
        'Metal',
        [2, 8, 8, 1],
        'Mineral vital para o funcionamento dos nervos e músculos; muito usado em adubos.'
      ],
      [
        20,
        'Ca',
        'Cálcio',
        40.078,
        'Metal Alcalino Terroso',
        4,
        '[Ar] 4s²',
        'Sólido',
        'Metal',
        [2, 8, 8, 2],
        'Principal componente dos ossos, dentes, mármore e cimento.'
      ],
      [
        21,
        'Sc',
        'Escândio',
        44.956,
        'Metal de Transição',
        4,
        '[Ar] 3d¹ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 9, 2],
        'Usado em ligas de alumínio de alta performance para bicicletas e aeronaves.'
      ],
      [
        22,
        'Ti',
        'Titânio',
        47.867,
        'Metal de Transição',
        4,
        '[Ar] 3d² 4s²',
        'Sólido',
        'Metal',
        [2, 8, 10, 2],
        'Extremamente forte, leve e biocompatível; usado em próteses médicas e foguetes.'
      ],
      [
        23,
        'V',
        'Vanádio',
        50.942,
        'Metal de Transição',
        4,
        '[Ar] 3d³ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 11, 2],
        'Adicionado ao aço para aumentar sua resistência mecânica e contra impactos.'
      ],
      [
        24,
        'Cr',
        'Cromo',
        51.996,
        'Metal de Transição',
        4,
        '[Ar] 3d⁵ 4s¹',
        'Sólido',
        'Metal',
        [2, 8, 13, 1],
        'Confere brilho e resistência à ferrugem no aço inoxidável e na cromagem.'
      ],
      [
        25,
        'Mn',
        'Manganês',
        54.938,
        'Metal de Transição',
        4,
        '[Ar] 3d⁵ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 13, 2],
        'Essencial na produção de aço e utilizado em pilhas alcalinas.'
      ],
      [
        26,
        'Fe',
        'Ferro',
        55.845,
        'Metal de Transição',
        4,
        '[Ar] 3d⁶ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 14, 2],
        'Metal mais utilizado na engenharia e responsável pelo transporte de oxigênio no sangue.'
      ],
      [
        27,
        'Co',
        'Cobalto',
        58.933,
        'Metal de Transição',
        4,
        '[Ar] 3d⁷ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 15, 2],
        'Usado em ímãs potentes, baterias de íons de lítio e pigmentos azuis.'
      ],
      [
        28,
        'Ni',
        'Níquel',
        58.693,
        'Metal de Transição',
        4,
        '[Ar] 3d⁸ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 16, 2],
        'Resistente à corrosão; empregado em moedas, baterias e aço inoxidável.'
      ],
      [
        29,
        'Cu',
        'Cobre',
        63.546,
        'Metal de Transição',
        4,
        '[Ar] 3d¹⁰ 4s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 1],
        'Excelente condutor elétrico e térmico; base da fiação elétrica mundial.'
      ],
      [
        30,
        'Zn',
        'Zinco',
        65.38,
        'Metal de Transição',
        4,
        '[Ar] 3d¹⁰ 4s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 2],
        'Protege o ferro contra ferrugem (galvanização) e fortalece o sistema imunológico.'
      ],
      [
        31,
        'Ga',
        'Gálio',
        69.723,
        'Metal Pós-transição',
        4,
        '[Ar] 3d¹⁰ 4s² 4p¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 3],
        'Derrete na palma da mão (ponto de fusão de 29,7 °C); usado em LEDs e semicondutores.'
      ],
      [
        32,
        'Ge',
        'Germânio',
        72.630,
        'Semimetal',
        4,
        '[Ar] 3d¹⁰ 4s² 4p²',
        'Sólido',
        'Semimetal',
        [2, 8, 18, 4],
        'Semicondutor importante em fibras ópticas e lentes infravermelhas.'
      ],
      [
        33,
        'As',
        'Arsênio',
        74.922,
        'Semimetal',
        4,
        '[Ar] 3d¹⁰ 4s² 4p³',
        'Sólido',
        'Semimetal',
        [2, 8, 18, 5],
        'Conhecido por sua toxicidade, mas também usado em semicondutores especiais.'
      ],
      [
        34,
        'Se',
        'Selênio',
        78.971,
        'Não-metal',
        4,
        '[Ar] 3d¹⁰ 4s² 4p⁴',
        'Sólido',
        'Não-metal',
        [2, 8, 18, 6],
        'Nutriente antioxidante essencial em pequenas quantidades; usado em células fotovoltaicas.'
      ],
      [
        35,
        'Br',
        'Bromo',
        79.904,
        'Halogênio',
        4,
        '[Ar] 3d¹⁰ 4s² 4p⁵',
        'Líquido',
        'Halogênio',
        [2, 8, 18, 7],
        'Único não-metal líquido em temperatura ambiente; usado em retardantes de chama.'
      ],
      [
        36,
        'Kr',
        'Criptônio',
        83.798,
        'Gás Nobre',
        4,
        '[Ar] 3d¹⁰ 4s² 4p⁶',
        'Gasoso',
        'Gás Nobre',
        [2, 8, 18, 8],
        'Usado em flashes fotográficos de alta velocidade e lâmpadas fluorescentes.'
      ],
      [
        37,
        'Rb',
        'Rubídio',
        85.468,
        'Metal Alcalino',
        5,
        '[Kr] 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 8, 1],
        'Metal alcalino muito reativo usado em relógios atômicos e pesquisas quânticas.'
      ],
      [
        38,
        'Sr',
        'Estrôncio',
        87.62,
        'Metal Alcalino Terroso',
        5,
        '[Kr] 5s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 8, 2],
        'Responsável pela cor vermelha brilhante nos fogos de artifício.'
      ],
      [
        39,
        'Y',
        'Ítrio',
        88.906,
        'Metal de Transição',
        5,
        '[Kr] 4d¹ 5s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 9, 2],
        'Usado em lasers, supercondutores e telas de LED.'
      ],
      [
        40,
        'Zr',
        'Zircônio',
        91.224,
        'Metal de Transição',
        5,
        '[Kr] 4d² 5s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 10, 2],
        'Muito resistente ao calor e à corrosão; usado em reatores nucleares e cerâmicas.'
      ],
      [
        41,
        'Nb',
        'Nióbio',
        92.906,
        'Metal de Transição',
        5,
        '[Kr] 4d⁴ 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 12, 1],
        'O Brasil detém a maior reserva mundial; torna o aço mais leve e supercondutor.'
      ],
      [
        42,
        'Mo',
        'Molibdênio',
        95.95,
        'Metal de Transição',
        5,
        '[Kr] 4d⁵ 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 13, 1],
        'Possui ponto de fusão altíssimo; usado em ligas de aço para motores e turbinas.'
      ],
      [
        43,
        'Tc',
        'Tecnécio',
        98.0,
        'Metal de Transição',
        5,
        '[Kr] 4d⁵ 5s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 13, 2],
        'Primeiro elemento produzido artificialmente; amplamente usado em exames de medicina nuclear.'
      ],
      [
        44,
        'Ru',
        'Rutênio',
        101.07,
        'Metal de Transição',
        5,
        '[Kr] 4d⁷ 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 15, 1],
        'Metal raro do grupo da platina usado em contatos elétricos resistentes ao desgaste.'
      ],
      [
        45,
        'Rh',
        'Ródio',
        102.91,
        'Metal de Transição',
        5,
        '[Kr] 4d⁸ 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 16, 1],
        'Metal precioso extremamente reflexivo; usado em catalisadores automotivos e joias.'
      ],
      [
        46,
        'Pd',
        'Paládio',
        106.42,
        'Metal de Transição',
        5,
        '[Kr] 4d¹⁰',
        'Sólido',
        'Metal',
        [2, 8, 18, 18],
        'Absorve grandes quantidades de hidrogênio; essencial em catalisadores e eletrônicos.'
      ],
      [
        47,
        'Ag',
        'Prata',
        107.87,
        'Metal de Transição',
        5,
        '[Kr] 4d¹⁰ 5s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 1],
        'Melhor condutor de eletricidade e calor entre todos os metais; usada em joias e painéis.'
      ],
      [
        48,
        'Cd',
        'Cádmio',
        112.41,
        'Metal de Transição',
        5,
        '[Kr] 4d¹⁰ 5s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 2],
        'Metal tóxico anteriormente comum em baterias NiCd e pigmentos.'
      ],
      [
        49,
        'In',
        'Índio',
        114.82,
        'Metal Pós-transição',
        5,
        '[Kr] 4d¹⁰ 5s² 5p¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 3],
        'Fundamental para telas sensíveis ao toque (touchscreen) e displays LCD.'
      ],
      [
        50,
        'Sn',
        'Estanho',
        118.71,
        'Metal Pós-transição',
        5,
        '[Kr] 4d¹⁰ 5s² 5p²',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 4],
        'Usado em soldas eletrônicas, revestimento de latas (folha de flandres) e bronze.'
      ],
      [
        51,
        'Sb',
        'Antimônio',
        121.76,
        'Semimetal',
        5,
        '[Kr] 4d¹⁰ 5s² 5p³',
        'Sólido',
        'Semimetal',
        [2, 8, 18, 18, 5],
        'Empregado em retardantes de chama, ligas de chumbo e semicondutores.'
      ],
      [
        52,
        'Te',
        'Telúrio',
        127.60,
        'Semimetal',
        5,
        '[Kr] 4d¹⁰ 5s² 5p⁴',
        'Sólido',
        'Semimetal',
        [2, 8, 18, 18, 6],
        'Utilizado em painéis solares de telureto de cádmio e discos regraváveis.'
      ],
      [
        53,
        'I',
        'Iodo',
        126.90,
        'Halogênio',
        5,
        '[Kr] 4d¹⁰ 5s² 5p⁵',
        'Sólido',
        'Halogênio',
        [2, 8, 18, 18, 7],
        'Essencial para a glândula tireoide (adicionado ao sal de cozinha) e usado como antisséptico.'
      ],
      [
        54,
        'Xe',
        'Xenônio',
        131.29,
        'Gás Nobre',
        5,
        '[Kr] 4d¹⁰ 5s² 5p⁶',
        'Gasoso',
        'Gás Nobre',
        [2, 8, 18, 18, 8],
        'Usado em faróis automotivos de alta intensidade e propulsores iônicos de satélites.'
      ],
      [
        55,
        'Cs',
        'Césio',
        132.91,
        'Metal Alcalino',
        6,
        '[Xe] 6s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 8, 1],
        'Define o segundo padrão nos relógios atômicos mais precisos do mundo.'
      ],
      [
        56,
        'Ba',
        'Bário',
        137.33,
        'Metal Alcalino Terroso',
        6,
        '[Xe] 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 18, 8, 2],
        'Usado como contraste em exames de raio-X digestivo e para dar cor verde a fogos.'
      ],
      [
        57,
        'La',
        'Lantânio',
        138.91,
        'Lantanídeo',
        6,
        '[Xe] 5d¹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 18, 9, 2],
        'Primeiro dos lantanídeos; usado em lentes de câmeras de alta qualidade e baterias híbridas.'
      ],
      [
        58,
        'Ce',
        'Cério',
        140.12,
        'Lantanídeo',
        6,
        '[Xe] 4f¹ 5d¹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 19, 9, 2],
        'Terra rara mais abundante; usado em pedras de isqueiro e polimento de vidros.'
      ],
      [
        59,
        'Pr',
        'Praseodímio',
        140.91,
        'Lantanídeo',
        6,
        '[Xe] 4f³ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 21, 8, 2],
        'Usado em ímãs permanentes de alta potência e óculos de proteção para soldadores.'
      ],
      [
        60,
        'Nd',
        'Neodímio',
        144.24,
        'Lantanídeo',
        6,
        '[Xe] 4f⁴ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 22, 8, 2],
        'Cria os ímãs permanentes mais fortes conhecidos, usados em fones de ouvido e turbinas eólicas.'
      ],
      [
        61,
        'Pm',
        'Promécio',
        145.0,
        'Lantanídeo',
        6,
        '[Xe] 4f⁵ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 23, 8, 2],
        'Único lantanídeo radioativo sem isótopos estáveis; usado em baterias nucleares espaciais.'
      ],
      [
        62,
        'Sm',
        'Samário',
        150.36,
        'Lantanídeo',
        6,
        '[Xe] 4f⁶ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 24, 8, 2],
        'Usado em ímãs resistentes a altas temperaturas e no tratamento de alguns tipos de câncer.'
      ],
      [
        63,
        'Eu',
        'Európio',
        151.96,
        'Lantanídeo',
        6,
        '[Xe] 4f⁷ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 25, 8, 2],
        'Produz fósforo vermelho e azul em telas e marcações antifalsificação em notas de Euro.'
      ],
      [
        64,
        'Gd',
        'Gadolínio',
        157.25,
        'Lantanídeo',
        6,
        '[Xe] 4f⁷ 5d¹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 25, 9, 2],
        'Amplamente utilizado como agente de contraste em exames de ressonância magnética.'
      ],
      [
        65,
        'Tb',
        'Térbio',
        158.93,
        'Lantanídeo',
        6,
        '[Xe] 4f⁹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 27, 8, 2],
        'Emite luz verde brilhante em lâmpadas fluorescentes e telas de smartphones.'
      ],
      [
        66,
        'Dy',
        'Disprósio',
        162.50,
        'Lantanídeo',
        6,
        '[Xe] 4f¹⁰ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 28, 8, 2],
        'Melhora o desempenho de ímãs de neodímio em motores de veículos elétricos.'
      ],
      [
        67,
        'Ho',
        'Hólmio',
        164.93,
        'Lantanídeo',
        6,
        '[Xe] 4f¹¹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 29, 8, 2],
        'Possui as maiores propriedades magnéticas de qualquer elemento natural.'
      ],
      [
        68,
        'Er',
        'Érbio',
        167.26,
        'Lantanídeo',
        6,
        '[Xe] 4f¹² 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 30, 8, 2],
        'Fundamental para amplificadores ópticos que transmitem dados da internet via fibra óptica.'
      ],
      [
        69,
        'Tm',
        'Túlio',
        168.93,
        'Lantanídeo',
        6,
        '[Xe] 4f¹³ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 31, 8, 2],
        'Lantanídeo mais raro; usado em aparelhos portáteis de raios-X e lasers cirúrgicos.'
      ],
      [
        70,
        'Yb',
        'Itérbio',
        173.05,
        'Lantanídeo',
        6,
        '[Xe] 4f¹⁴ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 32, 8, 2],
        'Usado em relógios atômicos ópticos ultraprecisos e ligas de aço inoxidável.'
      ],
      [
        71,
        'Lu',
        'Lutécio',
        174.97,
        'Lantanídeo',
        6,
        '[Xe] 4f¹⁴ 5d¹ 6s²',
        'Sólido',
        'Lantanídeo',
        [2, 8, 18, 32, 9, 2],
        'Último dos lantanídeos; usado em detectores de tomografia por emissão de pósitrons (PET).'
      ],
      [
        72,
        'Hf',
        'Háfnio',
        178.49,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d² 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 10, 2],
        'Excelente absorvedor de nêutrons usado em hastes de controle de submarinos nucleares.'
      ],
      [
        73,
        'Ta',
        'Tântalo',
        180.95,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d³ 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 11, 2],
        'Essencial na fabricação de capacitores minúsculos dentro de smartphones e notebooks.'
      ],
      [
        74,
        'W',
        'Tungstênio',
        183.84,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d⁴ 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 12, 2],
        'Possui o maior ponto de fusão de todos os metais (3.422 °C); usado em filamentos e brocas.'
      ],
      [
        75,
        'Re',
        'Rênio',
        186.21,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d⁵ 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 13, 2],
        'Usado em superligas para motores a jato capazes de suportar temperaturas extremas.'
      ],
      [
        76,
        'Os',
        'Ósmio',
        190.23,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d⁶ 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 14, 2],
        'Elemento natural mais denso da Terra; usado em pontas de canetas-tinteiro e contatos elétricos.'
      ],
      [
        77,
        'Ir',
        'Irídio',
        192.22,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d⁷ 6s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 15, 2],
        'Metal extremamente resistente à corrosão; sua presença em rochas marca a extinção dos dinossauros.'
      ],
      [
        78,
        'Pt',
        'Platina',
        195.08,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d⁹ 6s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 17, 1],
        'Metal nobre valioso usado em catalisadores químicos, joalheria e equipamentos de laboratório.'
      ],
      [
        79,
        'Au',
        'Ouro',
        196.97,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 1],
        'Metal precioso maleável que não oxida; usado em joias, reserva financeira e conectores eletrônicos.'
      ],
      [
        80,
        'Hg',
        'Mercúrio',
        200.59,
        'Metal de Transição',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s²',
        'Líquido',
        'Metal',
        [2, 8, 18, 32, 18, 2],
        'Único metal líquido em temperatura ambiente; historicamente usado em termômetros e barômetros.'
      ],
      [
        81,
        'Tl',
        'Tálio',
        204.38,
        'Metal Pós-transição',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 3],
        'Metal macio e muito tóxico usado em detectores infravermelhos e vidros especiais.'
      ],
      [
        82,
        'Pb',
        'Chumbo',
        207.2,
        'Metal Pós-transição',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 4],
        'Metal denso e maleável usado em baterias automotivas e blindagem contra radiação.'
      ],
      [
        83,
        'Bi',
        'Bismuto',
        208.98,
        'Metal Pós-transição',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p³',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 5],
        'Forma cristais geométricos iridescentes e é usado em medicamentos estomacais.'
      ],
      [
        84,
        'Po',
        'Polônio',
        209.0,
        'Semimetal',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p⁴',
        'Sólido',
        'Semimetal',
        [2, 8, 18, 32, 18, 6],
        'Elemento altamente radioativo descoberto por Marie e Pierre Curie em 1898.'
      ],
      [
        85,
        'At',
        'Astato',
        210.0,
        'Halogênio',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p⁵',
        'Sólido',
        'Halogênio',
        [2, 8, 18, 32, 18, 7],
        'Elemento natural mais raro da crosta terrestre; estudado para radioterapia direcionada.'
      ],
      [
        86,
        'Rn',
        'Radônio',
        222.0,
        'Gás Nobre',
        6,
        '[Xe] 4f¹⁴ 5d¹⁰ 6s² 6p⁶',
        'Gasoso',
        'Gás Nobre',
        [2, 8, 18, 32, 18, 8],
        'Gás nobre radioativo originado do decaimento natural do urânio no solo.'
      ],
      [
        87,
        'Fr',
        'Frâncio',
        223.0,
        'Metal Alcalino',
        7,
        '[Rn] 7s¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 8, 1],
        'Extremamente radioativo e instável; menos de 30 gramas existem na Terra a qualquer momento.'
      ],
      [
        88,
        'Ra',
        'Rádio',
        226.0,
        'Metal Alcalino Terroso',
        7,
        '[Rn] 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 18, 8, 2],
        'Descoberto por Marie Curie; brilha no escuro devido à intensa radioatividade.'
      ],
      [
        89,
        'Ac',
        'Actínio',
        227.0,
        'Actinídeo',
        7,
        '[Rn] 6d¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 18, 9, 2],
        'Primeiro da série dos actinídeos; emite um brilho azulado pálido no escuro.'
      ],
      [
        90,
        'Th',
        'Tório',
        232.04,
        'Actinídeo',
        7,
        '[Rn] 6d² 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 18, 10, 2],
        'Combustível nuclear promissor mais abundante que o urânio na crosta terrestre.'
      ],
      [
        91,
        'Pa',
        'Protactínio',
        231.04,
        'Actinídeo',
        7,
        '[Rn] 5f² 6d¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 20, 9, 2],
        'Metal radioativo denso e raro encontrado em minérios de urânio.'
      ],
      [
        92,
        'U',
        'Urânio',
        238.03,
        'Actinídeo',
        7,
        '[Rn] 5f³ 6d¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 21, 9, 2],
        'Principal combustível utilizado em usinas nucleares para geração de eletricidade.'
      ],
      [
        93,
        'Np',
        'Netúnio',
        237.0,
        'Actinídeo',
        7,
        '[Rn] 5f⁴ 6d¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 22, 9, 2],
        'Primeiro elemento transurânico sintetizado; nomeado em homenagem ao planeta Netuno.'
      ],
      [
        94,
        'Pu',
        'Plutônio',
        244.0,
        'Actinídeo',
        7,
        '[Rn] 5f⁶ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 24, 8, 2],
        'Usado em geradores termoelétricos de sondas espaciais como a Voyager e Curiosity.'
      ],
      [
        95,
        'Am',
        'Amerício',
        243.0,
        'Actinídeo',
        7,
        '[Rn] 5f⁷ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 25, 8, 2],
        'Presente em quantidades minúsculas em detectores de fumaça residenciais.'
      ],
      [
        96,
        'Cm',
        'Cúrio',
        247.0,
        'Actinídeo',
        7,
        '[Rn] 5f⁷ 6d¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 25, 9, 2],
        'Nomeado em homenagem a Marie e Pierre Curie; usado em espectrômetros espaciais.'
      ],
      [
        97,
        'Bk',
        'Berquélio',
        247.0,
        'Actinídeo',
        7,
        '[Rn] 5f⁹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 27, 8, 2],
        'Sintetizado pela primeira vez em Berkeley, Califórnia, em 1949.'
      ],
      [
        98,
        'Cf',
        'Califórnio',
        251.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹⁰ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 28, 8, 2],
        'Forte emissor de nêutrons usado para iniciar reatores nucleares e detectar ouro/petróleo.'
      ],
      [
        99,
        'Es',
        'Einstênio',
        252.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹¹ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 29, 8, 2],
        'Descoberto nos destroços do primeiro teste termonuclear em 1952; homenagem a Einstein.'
      ],
      [
        100,
        'Fm',
        'Férmio',
        257.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹² 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 30, 8, 2],
        'Elemento mais pesado que pode ser formado por bombardeamento de nêutrons em reatores.'
      ],
      [
        101,
        'Md',
        'Mendelévio',
        258.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹³ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 31, 8, 2],
        'Homenageia Dmitri Mendeleev, o criador da Tabela Periódica.'
      ],
      [
        102,
        'No',
        'Nobélio',
        259.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹⁴ 7s²',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 32, 8, 2],
        'Elemento sintético radioativo nomeado em homenagem a Alfred Nobel.'
      ],
      [
        103,
        'Lr',
        'Laurêncio',
        266.0,
        'Actinídeo',
        7,
        '[Rn] 5f¹⁴ 7s² 7p¹',
        'Sólido',
        'Actinídeo',
        [2, 8, 18, 32, 32, 8, 3],
        'Último elemento da série dos actinídeos; nomeado em homenagem a Ernest Lawrence.'
      ],
      [
        104,
        'Rf',
        'Rutherfórdio',
        267.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d² 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 10, 2],
        'Elemento transactinídeo sintético em homenagem ao físico Ernest Rutherford.'
      ],
      [
        105,
        'Db',
        'Dúbnio',
        268.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d³ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 11, 2],
        'Nomeado em homenagem à cidade russa de Dubna, importante centro de pesquisa nuclear.'
      ],
      [
        106,
        'Sg',
        'Seabórgio',
        269.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁴ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 12, 2],
        'Homenageia Glenn T. Seaborg, descobridor de dez elementos transurânicos.'
      ],
      [
        107,
        'Bh',
        'Bóhrio',
        270.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁵ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 13, 2],
        'Homenageia Niels Bohr, criador do modelo atômico com camadas eletrônicas.'
      ],
      [
        108,
        'Hs',
        'Hássio',
        277.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁶ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 14, 2],
        'Sintetizado na Alemanha; nomeado em homenagem ao estado alemão de Hesse.'
      ],
      [
        109,
        'Mt',
        'Meitnério',
        278.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁷ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 15, 2],
        'Homenageia Lise Meitner, física pioneira na descoberta da fissão nuclear.'
      ],
      [
        110,
        'Ds',
        'Darmstádtio',
        281.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁸ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 16, 2],
        'Descoberto em Darmstadt, Alemanha, através de colisões de íons em acelerador.'
      ],
      [
        111,
        'Rg',
        'Roentgênio',
        282.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d⁹ 7s²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 17, 2],
        'Homenageia Wilhelm Röntgen, descobridor dos raios-X.'
      ],
      [
        112,
        'Cn',
        'Copernício',
        285.0,
        'Metal de Transição',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s²',
        'Gasoso',
        'Metal',
        [2, 8, 18, 32, 32, 18, 2],
        'Elemento superpesado nomeado em homenagem ao astrônomo Nicolau Copérnico.'
      ],
      [
        113,
        'Nh',
        'Nihônio',
        286.0,
        'Metal Pós-transição',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p¹',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 18, 3],
        'Primeiro elemento descoberto na Ásia; seu nome vem de "Nihon" (Japão).'
      ],
      [
        114,
        'Fl',
        'Fleróvio',
        289.0,
        'Metal Pós-transição',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p²',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 18, 4],
        'Elemento superpesado sintético com meia-vida de apenas alguns segundos.'
      ],
      [
        115,
        'Mc',
        'Moscóvio',
        290.0,
        'Metal Pós-transição',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p³',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 18, 5],
        'Elemento artificial produzido em laboratório; homenageia a região de Moscou.'
      ],
      [
        116,
        'Lv',
        'Livermório',
        293.0,
        'Metal Pós-transição',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p⁴',
        'Sólido',
        'Metal',
        [2, 8, 18, 32, 32, 18, 6],
        'Homenageia o Laboratório Nacional Lawrence Livermore, nos Estados Unidos.'
      ],
      [
        117,
        'Ts',
        'Tenessino',
        294.0,
        'Halogênio',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p⁵',
        'Sólido',
        'Halogênio',
        [2, 8, 18, 32, 32, 18, 7],
        'Segundo elemento mais pesado já criado; homenageia o estado do Tennessee.'
      ],
      [
        118,
        'Og',
        'Oganessônio',
        294.0,
        'Gás Nobre',
        7,
        '[Rn] 5f¹⁴ 6d¹⁰ 7s² 7p⁶',
        'Sólido',
        'Gás Nobre',
        [2, 8, 18, 32, 32, 18, 8],
        'Elemento de maior número atômico da Tabela Periódica (Z = 118); homenagem a Yuri Oganessian.'
      ],
    ];

    return rawData.map((e) {
      return Elemento(
        numeroAtomico: e[0] as int,
        simbolo: e[1] as String,
        nome: e[2] as String,
        massaAtomica: (e[3] as num).toDouble(),
        familia: e[4] as String,
        periodo: e[5] as int,
        configuracao: e[6] as String,
        estado: e[7] as String,
        categoria: e[8] as String,
        camadas: List<int>.from(e[9] as List),
        resumo: e[10] as String,
      );
    }).toList();
  }
}

// ============================================================================
// HOME + NAVEGAÇÃO
// ============================================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _titulos = const [
    'Química Interativa',
    'Tabela Periódica (118)',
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
                applicationVersion: 'Versão 1.0 • Projeto Final',
                applicationIcon: const Icon(
                  Icons.science,
                  color: azulPrincipal,
                  size: 40,
                ),
                children: const [
                  Text(
                    'Aplicativo educacional completo com os 118 elementos da Tabela Periódica, visualização atômica, quiz e guia de estudos.',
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
                accountEmail: Text('118 Elementos • Modelo Atômico • Quiz'),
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
                subtitle: const Text('Abrir fonte oficial externa'),
                onTap: () {
                  Navigator.pop(context);
                  _abrirIupac();
                },
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Projeto Educacional • Flutter',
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

// ============================================================================
// TELA INICIAL
// ============================================================================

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
                          'Explore os 118 elementos, modelos atômicos e quizzes',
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
                title: 'Tabela Periódica Completa',
                subtitle: 'Todos os 118 elementos com modelo atômico animado',
                color: Colors.blue,
                onTap: () => onNavigate(1),
              ),
              const SizedBox(height: 14),
              _MenuCard(
                icon: Icons.quiz,
                title: 'Quiz Interativo',
                subtitle: 'Teste seus conhecimentos com feedback imediato',
                color: Colors.red,
                onTap: () => onNavigate(2),
              ),
              const SizedBox(height: 14),
              _MenuCard(
                icon: Icons.school,
                title: 'Área de Estudo',
                subtitle: 'Resumos de ligações, propriedades e fonte IUPAC',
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
                        'Dica: toque em qualquer elemento da tabela para ver seus elétrons orbitando o núcleo!',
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

// ============================================================================
// TABELA PERIÓDICA NO FORMATO CLÁSSICO (18 COLUNAS + LANTANÍDEOS/ACTINÍDEOS)
// ============================================================================

class TabelaPeriodicaScreen extends StatefulWidget {
  const TabelaPeriodicaScreen({super.key});

  @override
  State<TabelaPeriodicaScreen> createState() => _TabelaPeriodicaScreenState();
}

class _TabelaPeriodicaScreenState extends State<TabelaPeriodicaScreen> {
  final _todos = Elemento.getElementos();
  final _controllerBusca = TextEditingController();

  String _busca = '';
  String _familiaSelecionada = 'Todas';

  static final _posicoes = <int, List<int>>{
    1: [0, 0],
    2: [0, 17],
    3: [1, 0],
    4: [1, 1],
    5: [1, 12],
    6: [1, 13],
    7: [1, 14],
    8: [1, 15],
    9: [1, 16],
    10: [1, 17],
    11: [2, 0],
    12: [2, 1],
    13: [2, 12],
    14: [2, 13],
    15: [2, 14],
    16: [2, 15],
    17: [2, 16],
    18: [2, 17],
    19: [3, 0],
    20: [3, 1],
    21: [3, 2],
    22: [3, 3],
    23: [3, 4],
    24: [3, 5],
    25: [3, 6],
    26: [3, 7],
    27: [3, 8],
    28: [3, 9],
    29: [3, 10],
    30: [3, 11],
    31: [3, 12],
    32: [3, 13],
    33: [3, 14],
    34: [3, 15],
    35: [3, 16],
    36: [3, 17],
    37: [4, 0],
    38: [4, 1],
    39: [4, 2],
    40: [4, 3],
    41: [4, 4],
    42: [4, 5],
    43: [4, 6],
    44: [4, 7],
    45: [4, 8],
    46: [4, 9],
    47: [4, 10],
    48: [4, 11],
    49: [4, 12],
    50: [4, 13],
    51: [4, 14],
    52: [4, 15],
    53: [4, 16],
    54: [4, 17],
    55: [5, 0],
    56: [5, 1],
    57: [5, 2],
    58: [8, 3],
    59: [8, 4],
    60: [8, 5],
    61: [8, 6],
    62: [8, 7],
    63: [8, 8],
    64: [8, 9],
    65: [8, 10],
    66: [8, 11],
    67: [8, 12],
    68: [8, 13],
    69: [8, 14],
    70: [8, 15],
    71: [8, 16],
    72: [5, 3],
    73: [5, 4],
    74: [5, 5],
    75: [5, 6],
    76: [5, 7],
    77: [5, 8],
    78: [5, 9],
    79: [5, 10],
    80: [5, 11],
    81: [5, 12],
    82: [5, 13],
    83: [5, 14],
    84: [5, 15],
    85: [5, 16],
    86: [5, 17],
    87: [6, 0],
    88: [6, 1],
    89: [6, 2],
    90: [9, 3],
    91: [9, 4],
    92: [9, 5],
    93: [9, 6],
    94: [9, 7],
    95: [9, 8],
    96: [9, 9],
    97: [9, 10],
    98: [9, 11],
    99: [9, 12],
    100: [9, 13],
    101: [9, 14],
    102: [9, 15],
    103: [9, 16],
    104: [6, 3],
    105: [6, 4],
    106: [6, 5],
    107: [6, 6],
    108: [6, 7],
    109: [6, 8],
    110: [6, 9],
    111: [6, 10],
    112: [6, 11],
    113: [6, 12],
    114: [6, 13],
    115: [6, 14],
    116: [6, 15],
    117: [6, 16],
    118: [6, 17],
  };

  final _legenda = [
    {'nome': 'Metais alcalinos', 'cor': const Color(0xFF00838F)},
    {'nome': 'Metais alcalinoterrosos', 'cor': const Color(0xFFAD1457)},
    {'nome': 'Metais de transição', 'cor': const Color(0xFF5E35B1)},
    {'nome': 'Metais pós-transição', 'cor': const Color(0xFF2E7D32)},
    {'nome': 'Semimetais', 'cor': const Color(0xFF8D6E63)},
    {'nome': 'Ametais reativos', 'cor': const Color(0xFF1565C0)},
    {'nome': 'Gases nobres', 'cor': const Color(0xFF6A1B9A)},
    {'nome': 'Lantanídeos', 'cor': const Color(0xFF0277BD)},
    {'nome': 'Actinídeos', 'cor': const Color(0xFF6D4C41)},
  ];

  @override
  void dispose() {
    _controllerBusca.dispose();
    super.dispose();
  }

  String _grupoVisual(Elemento e) {
    if (e.familia == 'Metal Alcalino') return 'Metais alcalinos';
    if (e.familia == 'Metal Alcalino Terroso') return 'Metais alcalinoterrosos';
    if (e.familia == 'Metal de Transição') return 'Metais de transição';
    if (e.familia == 'Metal Pós-transição') return 'Metais pós-transição';
    if (e.categoria == 'Semimetal') return 'Semimetais';
    if (e.categoria == 'Gás Nobre') return 'Gases nobres';
    if (e.categoria == 'Lantanídeo') return 'Lantanídeos';
    if (e.categoria == 'Actinídeo') return 'Actinídeos';
    return 'Ametais reativos';
  }

  Color _corElemento(Elemento e) {
    final grupo = _grupoVisual(e);
    final item = _legenda.firstWhere(
      (l) => l['nome'] == grupo,
      orElse: () => {'cor': Colors.blueGrey},
    );
    return item['cor'] as Color;
  }

  bool _estaDestacado(Elemento e) {
    final texto = _busca.trim().toLowerCase();
    final bateBusca = texto.isEmpty ||
        e.nome.toLowerCase().contains(texto) ||
        e.simbolo.toLowerCase().contains(texto) ||
        e.numeroAtomico.toString() == texto;

    final bateFamilia = _familiaSelecionada == 'Todas' ||
        _grupoVisual(e) == _familiaSelecionada;

    return bateBusca && bateFamilia;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, Elemento> gridMap = {};
    for (final e in _todos) {
      final pos = _posicoes[e.numeroAtomico];
      if (pos != null) {
        gridMap['${pos[0]}_${pos[1]}'] = e;
      }
    }

    const double larguraCelula = 54;
    const double alturaCelula = 60;
    const double espaco = 3;

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controllerBusca,
                  onChanged: (v) => setState(() => _busca = v),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Destacar elemento (nome, símbolo ou nº)',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _busca.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              _controllerBusca.clear();
                              setState(() => _busca = '');
                              FocusScope.of(context).unfocus();
                            },
                          ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              if (_familiaSelecionada != 'Todas') ...[
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _familiaSelecionada = 'Todas'),
                  icon: const Icon(Icons.filter_alt_off, size: 18),
                  label: const Text('Limpar'),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: const Color(0xFF181A20),
            child: InteractiveViewer(
              constrained: false,
              boundaryMargin: const EdgeInsets.all(24),
              minScale: 0.45,
              maxScale: 2.5,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...List.generate(10, (linha) {
                      if (linha == 7) {
                        return const SizedBox(height: 14);
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: espaco),
                        child: Row(
                          children: List.generate(18, (coluna) {
                            final elemento = gridMap['${linha}_$coluna'];

                            if (elemento == null) {
                              return const SizedBox(
                                width: larguraCelula + espaco,
                                height: alturaCelula,
                              );
                            }

                            final cor = _corElemento(elemento);
                            final ativo = _estaDestacado(elemento);

                            return Padding(
                              padding: const EdgeInsets.only(right: espaco),
                              child: AnimatedOpacity(
                                duration: const Duration(milliseconds: 200),
                                opacity: ativo ? 1.0 : 0.22,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(6),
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
                                  child: Container(
                                    width: larguraCelula,
                                    height: alturaCelula,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: cor.withOpacity(0.28),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: cor.withOpacity(0.9),
                                        width: 1.2,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${elemento.numeroAtomico}',
                                          style: const TextStyle(
                                            fontSize: 9,
                                            color: Colors.white70,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            elemento.simbolo,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            elemento.nome,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 8.5,
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: (larguraCelula + espaco) * 18,
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 10,
                        children: _legenda.map((item) {
                          final nome = item['nome'] as String;
                          final cor = item['cor'] as Color;
                          final selecionada = _familiaSelecionada == nome;

                          return InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () {
                              setState(() {
                                _familiaSelecionada =
                                    selecionada ? 'Todas' : nome;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: selecionada
                                    ? cor.withOpacity(0.3)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selecionada ? cor : Colors.white12,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border:
                                          Border.all(color: cor, width: 2.5),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    nome,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// DETALHES DO ELEMENTO + MODELO ATÔMICO ANIMADO (BOHR)
// ============================================================================

class DetalhesElementoScreen extends StatefulWidget {
  final Elemento elemento;
  final Color cor;

  const DetalhesElementoScreen({
    super.key,
    required this.elemento,
    required this.cor,
  });

  @override
  State<DetalhesElementoScreen> createState() => _DetalhesElementoScreenState();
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${elemento.numeroAtomico}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        elemento.simbolo,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: azulPrincipal,
                        ),
                      ),
                    ],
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
                        'Massa: ${elemento.massaAtomica} u',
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
          const SizedBox(height: 16),
          _InfoCard(
            titulo: 'Modelo Atômico (Camadas de Bohr)',
            icone: FontAwesomeIcons.atom,
            children: [
              Center(
                child: ModeloAtomicoWidget(
                  simbolo: elemento.simbolo,
                  camadas: elemento.camadas,
                  corDestaque: widget.cor,
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'Distribuição por camadas: ${elemento.camadas.join(" - ")}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: azulPrincipal,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _InfoCard(
            titulo: 'Sobre o elemento',
            icone: Icons.description_outlined,
            children: [
              Text(
                elemento.resumo,
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _InfoCard(
            titulo: 'Propriedades Químicas',
            icone: Icons.info_outline,
            children: [
              _linha('Nome', elemento.nome),
              _linha('Número atômico (Z)', elemento.numeroAtomico.toString()),
              _linha('Massa atômica', '${elemento.massaAtomica} u'),
              _linha('Família / Grupo', elemento.familia),
              _linha('Período', '${elemento.periodo}º período'),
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
            width: 145,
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

class ModeloAtomicoWidget extends StatefulWidget {
  final String simbolo;
  final List<int> camadas;
  final Color corDestaque;

  const ModeloAtomicoWidget({
    super.key,
    required this.simbolo,
    required this.camadas,
    required this.corDestaque,
  });

  @override
  State<ModeloAtomicoWidget> createState() => _ModeloAtomicoWidgetState();
}

class _ModeloAtomicoWidgetState extends State<ModeloAtomicoWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        color: const Color(0xFF0D1333),
        borderRadius: BorderRadius.circular(20),
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _AtomoPainter(
              camadas: widget.camadas,
              progresso: _controller.value,
              corNucleo: widget.corDestaque,
            ),
            child: Center(
              child: Text(
                widget.simbolo,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AtomoPainter extends CustomPainter {
  final List<int> camadas;
  final double progresso;
  final Color corNucleo;

  _AtomoPainter({
    required this.camadas,
    required this.progresso,
    required this.corNucleo,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centro = Offset(size.width / 2, size.height / 2);
    final raioMaximo = (size.width / 2) - 16;
    final raioNucleo = 18.0;

    final paintOrbita = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final paintEletron = Paint()
      ..color = Colors.cyanAccent
      ..style = PaintingStyle.fill;

    final totalCamadas = camadas.length;
    final espacoEntreCamadas =
        totalCamadas > 0 ? (raioMaximo - raioNucleo) / totalCamadas : 0.0;

    for (int i = 0; i < totalCamadas; i++) {
      final raioCamada = raioNucleo + espacoEntreCamadas * (i + 1);
      canvas.drawCircle(centro, raioCamada, paintOrbita);

      final qtdEletrons = camadas[i];
      final direcao = i.isEven ? 1 : -1;
      final velocidade = (totalCamadas - i) * 0.5 + 0.5;
      final anguloBase = progresso * 2 * math.pi * velocidade * direcao;

      for (int e = 0; e < qtdEletrons; e++) {
        final angulo = anguloBase + (2 * math.pi * e / qtdEletrons);
        final x = centro.dx + raioCamada * math.cos(angulo);
        final y = centro.dy + raioCamada * math.sin(angulo);
        canvas.drawCircle(Offset(x, y), 3.3, paintEletron);
      }
    }

    final paintNucleo = Paint()
      ..color = corNucleo
      ..style = PaintingStyle.fill;
    canvas.drawCircle(centro, raioNucleo, paintNucleo);
  }

  @override
  bool shouldRepaint(covariant _AtomoPainter oldDelegate) {
    return oldDelegate.progresso != progresso;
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

// ============================================================================
// QUIZ INTERATIVO EXPANDIDO
// ============================================================================

class PerguntaQuiz {
  final String pergunta;
  final List<String> opcoes;
  final int respostaCorreta;
  final String explicacao;

  const PerguntaQuiz({
    required this.pergunta,
    required this.opcoes,
    required this.respostaCorreta,
    required this.explicacao,
  });
}

class QuizInterativoScreen extends StatefulWidget {
  const QuizInterativoScreen({super.key});

  @override
  State<QuizInterativoScreen> createState() => _QuizInterativoScreenState();
}

class _QuizInterativoScreenState extends State<QuizInterativoScreen> {
  final List<PerguntaQuiz> _perguntas = const [
    PerguntaQuiz(
      pergunta: 'Qual é o símbolo químico do Oxigênio?',
      opcoes: ['Ox', 'O', 'Og', 'Oi'],
      respostaCorreta: 1,
      explicacao:
          'O símbolo do Oxigênio é O (número atômico 8). Og é o Oganessônio.',
    ),
    PerguntaQuiz(
      pergunta: 'Qual elemento possui número atômico 1?',
      opcoes: ['Hélio', 'Carbono', 'Hidrogênio', 'Lítio'],
      respostaCorreta: 2,
      explicacao:
          'O Hidrogênio (H) possui apenas 1 próton no núcleo, portanto Z = 1.',
    ),
    PerguntaQuiz(
      pergunta: 'Qual destes elementos é um Gás Nobre?',
      opcoes: ['Sódio', 'Neônio', 'Cloro', 'Cálcio'],
      respostaCorreta: 1,
      explicacao:
          'O Neônio (Ne) pertence ao grupo 18 (Gases Nobres), com camada de valência completa.',
    ),
    PerguntaQuiz(
      pergunta: 'Qual é o símbolo do Sódio?',
      opcoes: ['S', 'So', 'Sd', 'Na'],
      respostaCorreta: 3,
      explicacao:
          'Vem do latim "Natrium" (Na). O símbolo S pertence ao Enxofre.',
    ),
    PerguntaQuiz(
      pergunta: 'O Cloro (Cl) pertence a qual categoria?',
      opcoes: ['Halogênio', 'Gás Nobre', 'Semimetal', 'Metal Alcalino'],
      respostaCorreta: 0,
      explicacao: 'O Cloro faz parte da família dos Halogênios (Grupo 17).',
    ),
    PerguntaQuiz(
      pergunta: 'Qual é o único metal líquido em temperatura ambiente?',
      opcoes: ['Bromo', 'Gálio', 'Mercúrio', 'Chumbo'],
      respostaCorreta: 2,
      explicacao:
          'O Mercúrio (Hg) é líquido a 25 °C. O Bromo também é líquido, mas é um não-metal.',
    ),
    PerguntaQuiz(
      pergunta: 'Qual elemento é a base de toda a química orgânica?',
      opcoes: ['Silício', 'Carbono', 'Nitrogênio', 'Ferro'],
      respostaCorreta: 1,
      explicacao:
          'O Carbono (C) é tetravalente e forma longas cadeias essenciais para a vida.',
    ),
    PerguntaQuiz(
      pergunta:
          'Quantos elementos existem atualmente na Tabela Periódica oficial?',
      opcoes: ['108', '112', '118', '120'],
      respostaCorreta: 2,
      explicacao:
          'A Tabela Periódica possui 118 elementos confirmados pela IUPAC, indo do Hidrogênio (1) ao Oganessônio (118).',
    ),
  ];

  int _indice = 0;
  int? _selecionada;
  int _pontos = 0;
  bool _respondeu = false;

  void _confirmar() {
    if (_selecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione uma alternativa antes de continuar.'),
        ),
      );
      return;
    }

    if (!_respondeu) {
      setState(() {
        _respondeu = true;
        if (_selecionada == _perguntas[_indice].respostaCorreta) {
          _pontos++;
        }
      });
      return;
    }

    if (_indice == _perguntas.length - 1) {
      _mostrarResultado();
      return;
    }

    setState(() {
      _indice++;
      _selecionada = null;
      _respondeu = false;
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
          title: const Text('Quiz Concluído!'),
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
                  _respondeu = false;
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
            Text(
              'Pontos: $_pontos',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: progresso,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: 20),
        Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              pergunta.pergunta,
              style: const TextStyle(
                fontSize: 20,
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
            Color? cardColor;
            if (_respondeu) {
              if (index == pergunta.respostaCorreta) {
                cardColor = Colors.green[100];
              } else if (index == _selecionada) {
                cardColor = Colors.red[100];
              }
            }

            return Card(
              color: cardColor,
              child: RadioListTile<int>(
                value: index,
                groupValue: _selecionada,
                title: Text(pergunta.opcoes[index]),
                onChanged: _respondeu
                    ? null
                    : (valor) {
                        setState(() {
                          _selecionada = valor;
                        });
                      },
              ),
            );
          },
        ),
        if (_respondeu) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[200]!),
            ),
            child: Text(
              pergunta.explicacao,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _confirmar,
          icon: Icon(_respondeu ? Icons.arrow_forward : Icons.check),
          label: Text(
            !_respondeu
                ? 'Verificar resposta'
                : (_indice == _perguntas.length - 1
                    ? 'Ver resultado final'
                    : 'Próxima pergunta'),
          ),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// ÁREA DE ESTUDO
// ============================================================================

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
          content: Text(texto, style: const TextStyle(height: 1.4)),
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
          'Guia de Estudos',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: azulPrincipal,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Toque nos tópicos abaixo para revisar conceitos essenciais de Química.',
          style: TextStyle(color: Colors.grey[700]),
        ),
        const SizedBox(height: 20),
        _EstudoCard(
          icon: Icons.table_chart,
          title: 'Organização da Tabela',
          description:
              'Períodos (linhas), famílias (colunas) e número atômico.',
          color: Colors.blue,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Organização da Tabela',
              icone: Icons.table_chart,
              texto:
                  '• Número Atômico (Z): indica a quantidade de prótons no núcleo.\n'
                  '• Períodos (1 a 7): linhas horizontais que indicam o número de camadas eletrônicas do átomo.\n'
                  '• Famílias/Grupos (1 a 18): colunas verticais que reúnem elementos com propriedades químicas semelhantes.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: FontAwesomeIcons.atom,
          title: 'Modelo Atômico de Bohr',
          description:
              'Como os elétrons se distribuem nas camadas K, L, M, N, O, P, Q.',
          color: Colors.indigo,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Camadas Eletrônicas',
              icone: FontAwesomeIcons.atom,
              texto:
                  'Os elétrons orbitam o núcleo em até 7 níveis de energia (camadas K, L, M, N, O, P, Q).\n\n'
                  'A camada mais externa é chamada de Camada de Valência e define como o átomo faz ligações químicas.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.bubble_chart,
          title: 'Ligações Químicas',
          description: 'Diferença entre ligação iônica, covalente e metálica.',
          color: Colors.green,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Ligações Químicas',
              icone: Icons.bubble_chart,
              texto:
                  '• Ligação Iônica: transferência definitiva de elétrons (ex: Metal + Não-metal, como NaCl).\n'
                  '• Ligação Covalente: compartilhamento de pares de elétrons (ex: Não-metal + Não-metal, como H₂O).\n'
                  '• Ligação Metálica: "mar de elétrons" livres entre átomos metálicos.',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.straighten,
          title: 'Propriedades Periódicas',
          description:
              'Raio atômico, eletronegatividade e energia de ionização.',
          color: Colors.orange,
          onTap: () {
            _mostrarExplicacao(
              context,
              titulo: 'Propriedades Periódicas',
              icone: Icons.straighten,
              texto:
                  '• Raio Atômico: aumenta de cima para baixo na família e da direita para a esquerda no período.\n'
                  '• Eletronegatividade: tendência de atrair elétrons; cresce da esquerda para a direita e de baixo para cima (o Flúor é o mais eletronegativo).',
            );
          },
        ),
        const SizedBox(height: 12),
        _EstudoCard(
          icon: Icons.open_in_new,
          title: 'Tabela Periódica Oficial (IUPAC)',
          description: 'Abra o site oficial da União Internacional de Química.',
          color: Colors.red,
          onTap: () {
            onAbrirIupac();
          },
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
