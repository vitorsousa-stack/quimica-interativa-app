import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class SimulacoesScreen extends StatelessWidget {
  const SimulacoesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulações'),
        backgroundColor: const Color(0xFF1A237E),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5F5F5),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Simulações Interativas',
                style: GoogleFonts.roboto(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1A237E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Visualize conceitos químicos na prática',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 20),
              _buildSimulationCard(
                icon: FontAwesomeIcons.table,
                title: 'Organização da Tabela',
                description: 'Animação mostrando como a tabela periódica foi criada',
                color: const Color(0xFF42A5F5),
              ),
              const SizedBox(height: 12),
              _buildSimulationCard(
                icon: FontAwesomeIcons.atom,
                title: 'Ligação Iônica',
                description: 'Simulação interativa de ligações iônicas',
                color: const Color(0xFF4CAF50),
              ),
              const SizedBox(height: 12),
              _buildSimulationCard(
                icon: FontAwesomeIcons.ruler,
                title: 'Raio Atômico',
                description: 'Comparação visual do tamanho dos átomos',
                color: const Color(0xFFFFA726),
              ),
              const SizedBox(height: 12),
              _buildSimulationCard(
                icon: FontAwesomeIcons.video,
                title: 'Vídeo: História da Tabela Periódica',
                description: 'Documentário sobre a evolução da tabela',
                color: const Color(0xFFEF5350),
              ),
              const SizedBox(height: 12),
              _buildSimulationCard(
                icon: FontAwesomeIcons.flask,
                title: 'Experimentação Virtual',
                description: 'Realize experimentos químicos virtualmente',
                color: const Color(0xFF9C27B0),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.lightbulb,
                      color: Colors.blue[700],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dica:',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                          Text(
                            'Use as simulações para entender melhor os conceitos teóricos',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimulationCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        // Aqui você pode adicionar navegação para a simulação específica
        ScaffoldMessenger.of(globalContext!).showSnackBar(
          SnackBar(
            content: Text('Abrindo: $title'),
            backgroundColor: color,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A237E),
                    ),
                  ),
                  Text(
                    description,
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              FontAwesomeIcons.play,
              color: color,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// Context global para o SnackBar
GlobalKey<ScaffoldMessengerState>? globalContext;