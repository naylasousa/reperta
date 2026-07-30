import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/essay_entry.dart';
import '../services/draft_service.dart';

/// Tela de detalhe de uma redação já salva no histórico.
/// É acessada a partir do card de histórico na [EssayScreen].
///
/// Se o usuário excluir a redação aqui, a tela retorna `true`
/// via Navigator.pop para que a tela anterior remova o item da lista.
class EssayDetailScreen extends StatelessWidget {
  final EssayEntry entry;

  const EssayDetailScreen({super.key, required this.entry});

  String _formatarData(DateTime data) {
    const meses = [
      'jan', 'fev', 'mar', 'abr', 'mai', 'jun',
      'jul', 'ago', 'set', 'out', 'nov', 'dez',
    ];
    return '${data.day} de ${meses[data.month - 1]} de ${data.year}';
  }

  Future<void> _confirmarExclusao(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Excluir redação?'),
        content: Text('"${entry.titulo}" será removida do seu histórico permanentemente.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      await DraftService().removeFromHistory(entry.id);
      if (context.mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Redação'),
        actions: [
          IconButton(
            tooltip: 'Excluir',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () => _confirmarExclusao(context),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    entry.titulo,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                  ),
                ),
                if (entry.nota != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLighter,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${entry.nota}',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${entry.palavras} palavras • salva em ${_formatarData(entry.data)}',
              style: TextStyle(color: AppTheme.textMid),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                boxShadow: AppTheme.softShadow(),
              ),
              child: Text(
                entry.texto,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.8,
                  color: AppTheme.textDark,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}