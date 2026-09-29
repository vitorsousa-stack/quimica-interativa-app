import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quizzes Interativos'),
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
                'Teste seus conhecimentos',
                style: GoogleFonts.roboto(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1A237E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Complete os quizzes e avalie seu aprendizado',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 20),
              _buildQuizCard(
                context,
                title: 'Símbolos Químicos',
                description: 'Identifique os símbolos dos elementos',
                dificuldade: 'Fácil',
                estrelas: 1,
                perguntas: 10,
                color: const Color(0xFF4CAF50),
                icon: FontAwesomeIcons.pencil,
              ),
              const SizedBox(height: 12),
              _buildQuizCard(
                context,
                title: 'Famílias da Tabela',
                description: 'Classifique os elementos por família',
                dificuldade: 'Médio',
                estrelas: 2,
                perguntas: 8,
                color: const Color(0xFFFFA726),
                icon: FontAwesomeIcons.layerGroup,
              ),
              const SizedBox(height: 12),
              _buildQuizCard(
                context,
                title: 'Propriedades Periódicas',
                description: 'Questões sobre propriedades dos elementos',
                dificuldade: 'Difícil',
                estrelas: 3,
                perguntas: 12,
                color: const Color(0xFFEF5350),
                icon: FontAwesomeIcons.chartLine,
              ),
              const SizedBox(height: 12),
              _buildQuizCard(
                context,
                title: 'Quiz Rápido',
                description: '5 perguntas para testar seu conhecimento',
                dificuldade: 'Fácil',
                estrelas: 1,
                perguntas: 5,
                color: const Color(0xFF42A5F5),
                icon: FontAwesomeIcons.bolt,
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A237E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      FontAwesomeIcons.circleCheck,
                      color: Color(0xFF4CAF50),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Progresso',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF1A237E),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: Colors.grey[300],
                            color: const Color(0xFF1A237E),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '3/12',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1A237E),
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

  Widget _buildQuizCard(
    BuildContext context, {
    required String title,
    required String description,
    required String dificuldade,
    required int estrelas,
    required int perguntas,
    required Color color,
    required IconData icon,
  }) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Iniciando quiz: $title'),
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
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      ...List.generate(estrelas, (index) {
                        return const Icon(
                          Icons.star,
                          color: Color(0xFFFFD54F),
                          size: 14,
                        );
                      }),
                      ...List.generate(3 - estrelas, (index) {
                        return const Icon(
                          Icons.star_border,
                          color: Color(0xFFFFD54F),
                          size: 14,
                        );
                      }),
                      const SizedBox(width: 8),
                      Text(
                        '$perguntas perguntas',
                        style: GoogleFonts.roboto(
                          fontSize: 11,
                          color: Colors.grey[500],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          dificuldade,
                          style: GoogleFonts.roboto(
                            fontSize: 10,
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              FontAwesomeIcons.chevronRight,
              color: Colors.grey[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}