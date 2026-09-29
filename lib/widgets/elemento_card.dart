import 'package:flutter/material.dart';
import '../models/elemento.dart';

class ElementoCard extends StatelessWidget {
  final Elemento elemento;
  final VoidCallback onTap;

  const ElementoCard({
    super.key,
    required this.elemento,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color cor = _getCategoriaCor(elemento.categoria);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: cor,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              elemento.simbolo,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            Text(
              elemento.numeroAtomico.toString(),
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
            Text(
              elemento.nome,
              style: TextStyle(
                fontSize: 8,
                color: Colors.grey[700],
                overflow: TextOverflow.ellipsis,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoriaCor(String categoria) {
    switch (categoria) {
      case 'Metal':
        return const Color(0xFFFADBD8);
      case 'Não-metal':
        return const Color(0xFFD5D8DC);
      case 'Gás Nobre':
        return const Color(0xFFD4E6F1);
      case 'Halogênio':
        return const Color(0xFFF9E79F);
      case 'Semimetal':
        return const Color(0xFFA9CCE3);
      default:
        return Colors.grey[300]!;
    }
  }
}