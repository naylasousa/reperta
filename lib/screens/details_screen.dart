import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_theme.dart';
import '../models/repertoire.dart';

class DetalhesScreen extends StatefulWidget {
  final Repertorio repertorio;
  final VoidCallback onFavoritoToggle;

  const DetalhesScreen({
    super.key,
    required this.repertorio,
    required this.onFavoritoToggle,
  });

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  void _copiarCitacao() {
    Clipboard.setData(
      ClipboardData(
        text: '"${widget.repertorio.citacao}" — ${widget.repertorio.autor}',
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✓ Citação copiada para a área de transferência!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cor = AppTheme.getCategoryColor(widget.repertorio.categoria);
    final icone = AppTheme.getCategoryIcon(widget.repertorio.categoria);

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: CustomScrollView(
        slivers: [
          // ─── AppBar customizado ─────────────────────────────────
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppTheme.primary,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(
                  widget.repertorio.isFavorito
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: widget.repertorio.isFavorito
                      ? AppTheme.accentLight
                      : Colors.white,
                ),
                onPressed: () {
                  widget.onFavoritoToggle();
                  setState(() {});
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primary, AppTheme.primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 56, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: cor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: cor.withOpacity(0.5),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(icone, size: 13, color: Colors.white),
                              const SizedBox(width: 5),
                              Text(
                                widget.repertorio.categoria,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.repertorio.titulo,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.repertorio.autor,
                          style: TextStyle(
                            color: AppTheme.accentLight,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ─── Conteúdo ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Citação
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.divider),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withOpacity(0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: cor.withOpacity(0.08),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.format_quote_rounded,
                                color: cor,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Citação',
                                style: TextStyle(
                                  color: cor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: _copiarCitacao,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: cor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.copy_rounded,
                                        size: 13,
                                        color: cor,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Copiar',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: cor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            '"${widget.repertorio.citacao}"',
                            style: const TextStyle(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                              height: 1.7,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                          child: Text(
                            '— ${widget.repertorio.autor}',
                            style: TextStyle(
                              fontSize: 13,
                              color: cor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Contexto
                  _InfoCard(
                    icone: Icons.history_edu_rounded,
                    titulo: 'Contexto / Obra',
                    conteudo: widget.repertorio.contexto,
                    cor: AppTheme.primary,
                  ),

                  const SizedBox(height: 14),

                  // Como usar
                  _InfoCard(
                    icone: Icons.lightbulb_rounded,
                    titulo: 'Como usar na redação',
                    conteudo: widget.repertorio.comoUsar,
                    cor: AppTheme.accent,
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String conteudo;
  final Color cor;

  const _InfoCard({
    required this.icone,
    required this.titulo,
    required this.conteudo,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: cor.withOpacity(0.07),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icone, color: cor, size: 18),
                const SizedBox(width: 8),
                Text(
                  titulo,
                  style: TextStyle(
                    color: cor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              conteudo,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: AppTheme.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
