import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/repertoire.dart';

class RepertorioCard extends StatelessWidget {
  final Repertorio repertorio;
  final VoidCallback onTap;
  final VoidCallback onFavoritoToggle;

  const RepertorioCard({
    super.key,
    required this.repertorio,
    required this.onTap,
    required this.onFavoritoToggle,
  });

  @override
  Widget build(BuildContext context) {
    final cor = AppTheme.getCategoryColor(repertorio.categoria);
    final icone = AppTheme.getCategoryIcon(repertorio.categoria);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.divider),
            ),
            padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ícone de categoria
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: cor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(icone, color: cor, size: 22),
                    ),
                    const SizedBox(width: 12),

                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  repertorio.titulo,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: AppTheme.textDark,
                                    height: 1.3,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (repertorio.destaque)
                                Padding(
                                  padding: const EdgeInsets.only(left: 6, top: 1),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accent.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      '⭐',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            repertorio.autor,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textMid,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: cor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              repertorio.categoria,
                              style: TextStyle(
                                fontSize: 10,
                                color: cor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Botão favorito
                    IconButton(
                      icon: Icon(
                        repertorio.isFavorito
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: repertorio.isFavorito
                            ? AppTheme.accent
                            : AppTheme.textLight,
                        size: 22,
                      ),
                      onPressed: onFavoritoToggle,
                    ),
                  ],
                ),

                // Trecho da citação
                Padding(
                  padding: const EdgeInsets.only(top: 10, right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.creamDark,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.format_quote_rounded,
                            size: 14, color: cor.withOpacity(0.7)),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            repertorio.citacao,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontStyle: FontStyle.italic,
                              color: AppTheme.textMid,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
