import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      ['Como salvar uma redação?', 'Use o botão “Salvar Redação” na tela de redação.'],
      ['Como adicionar favoritos?', 'Toque no ícone de marcador em qualquer repertório.'],
      ['O app funciona offline?', 'Grande parte do conteúdo fica disponível offline.'],
      ['Como recuperar meu rascunho?', 'O Reperta+ salva automaticamente seus rascunhos.'],
    ];

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(title: const Text('Central de Ajuda')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: faqs.map((f) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: ExpansionTile(
              leading: Icon(Icons.help_outline_rounded, color: AppTheme.primary),
              title: Text(
                f[0],
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(f[1]),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}