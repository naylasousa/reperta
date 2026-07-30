import 'dart:async';
import 'package:flutter/material.dart';
import '../services/draft_service.dart';
import '../models/essay_entry.dart';
import '../core/theme/app_theme.dart';
import 'essay_detail_screen.dart';

class EssayScreen extends StatefulWidget {
  const EssayScreen({super.key});

  @override
  State<EssayScreen> createState() => _EssayScreenState();
}

class _EssayScreenState extends State<EssayScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _textoController = TextEditingController();
  final DraftService _draftService = DraftService();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  Timer? _autoSaveTimer;

  int palavras = 0;
  int caracteres = 0;
  final int metaPalavras = 900;

  bool _carregandoHistorico = true;
  List<EssayEntry> _historico = [];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    _carregarRascunho();
    _carregarHistorico();

    _textoController.addListener(_aoEditar);
    _tituloController.addListener(_agendarAutoSave);

    _animationController.forward();
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _textoController.removeListener(_aoEditar);
    _tituloController.removeListener(_agendarAutoSave);
    _tituloController.dispose();
    _textoController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _carregarRascunho() async {
    _textoController.text = await _draftService.loadDraft();
    _tituloController.text = await _draftService.loadDraftTitle();
    _atualizarContadores();
  }

  Future<void> _carregarHistorico() async {
    final historico = await _draftService.loadHistory();
    if (!mounted) return;
    setState(() {
      _historico = historico;
      _carregandoHistorico = false;
    });
  }

  void _aoEditar() {
    _atualizarContadores();
    _agendarAutoSave();
  }

  void _agendarAutoSave() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(const Duration(milliseconds: 800), () {
      _draftService.saveDraft(
        _textoController.text,
        titulo: _tituloController.text,
      );
    });
  }

  void _atualizarContadores() {
    final texto = _textoController.text;

    final novasPalavras = texto
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .length;

    setState(() {
      caracteres = texto.length;
      palavras = texto.trim().isEmpty ? 0 : novasPalavras;
    });
  }

  double get progresso => (palavras / metaPalavras).clamp(0, 1);

  Future<void> _salvarNoHistorico() async {
    if (_textoController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escreva sua redação antes de salvar.')),
      );
      return;
    }

    final nota = await _pedirNota();
    // Usuário fechou o diálogo sem confirmar (voltou ao editor de propósito)
    if (nota == _canceladoPeloUsuario) return;

    final entry = await _draftService.addToHistory(
      titulo: _tituloController.text,
      texto: _textoController.text,
      palavras: palavras,
      nota: nota,
    );

    await _draftService.deleteDraft();

    if (!mounted) return;

    setState(() {
      _historico = [entry, ..._historico];
      _tituloController.clear();
      _textoController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Redação salva no seu histórico!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  // Sentinela para diferenciar "usuário cancelou" de "usuário deixou em branco"
  static const int _canceladoPeloUsuario = -1;

  Future<int?> _pedirNota() async {
    final controller = TextEditingController();

    return showDialog<int?>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Salvar redação'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Se você já recebeu uma correção, pode registrar a nota (0 a 1000). Isso é opcional.',
              style: TextStyle(color: AppTheme.textMid),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Ex: 920',
                prefixIcon: Icon(Icons.grade_rounded),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, _canceladoPeloUsuario),
            child: const Text('Voltar a editar'),
          ),
          FilledButton(
            onPressed: () {
              final texto = controller.text.trim();
              final nota = int.tryParse(texto);
              Navigator.pop(context, (nota != null && nota >= 0 && nota <= 1000) ? nota : null);
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  void _abrirRedacaoSalva(EssayEntry entry) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EssayDetailScreen(entry: entry),
      ),
    ).then((removido) {
      if (removido == true) {
        setState(() {
          _historico.removeWhere((e) => e.id == entry.id);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _salvarNoHistorico,
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.save_rounded, color: Colors.white),
        label: const Text(
          'Salvar Redação',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: AppTheme.spaceXl),
                      _buildStatsGrid(),
                      const SizedBox(height: AppTheme.spaceXl),
                      _buildProgressCard(),
                      const SizedBox(height: AppTheme.spaceXl),
                      _buildEditorCard(),
                      const SizedBox(height: AppTheme.spaceXl),
                      _buildHistorySection(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Redação ENEM',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Continue desenvolvendo sua redação',
                style: TextStyle(color: AppTheme.textMid),
              ),
            ],
          ),
        ),
        if (_textoController.text.isNotEmpty ||
            _tituloController.text.isNotEmpty)
          IconButton(
            tooltip: 'Começar uma nova redação',
            onPressed: _confirmarNovaRedacao,
            icon: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryLighter,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(Icons.add_rounded, color: AppTheme.primary),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryLighter,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(Icons.edit_note_rounded, color: AppTheme.primary),
          ),
      ],
    );
  }

  Future<void> _confirmarNovaRedacao() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Começar nova redação?'),
        content: const Text(
          'O texto atual ainda não salvo no histórico será substituído.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Começar nova'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      await _draftService.deleteDraft();
      if (!mounted) return;
      setState(() {
        _tituloController.clear();
        _textoController.clear();
      });
    }
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.text_fields_rounded,
            title: 'Palavras',
            value: '$palavras',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.sort_by_alpha_rounded,
            title: 'Caracteres',
            value: '$caracteres',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.flag_rounded,
            title: 'Meta',
            value: '$metaPalavras',
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: AppTheme.softShadow(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.trending_up_rounded, color: AppTheme.primary),
              const SizedBox(width: 8),
              const Text(
                'Progresso desta redação',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progresso),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 10,
                borderRadius: BorderRadius.circular(12),
                backgroundColor: AppTheme.primaryLighter,
                valueColor: AlwaysStoppedAnimation(AppTheme.primary),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            '${(progresso * 100).toInt()}% da meta de palavras concluída',
            style: TextStyle(
              color: AppTheme.textMid,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: AppTheme.softShadow(),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: TextField(
              controller: _tituloController,
              decoration: InputDecoration(
                hintText: 'Título da redação',
                filled: true,
                fillColor: AppTheme.creamDark,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: Icon(
                  Icons.title_rounded,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          SizedBox(
            height: 420,
            child: TextField(
              controller: _textoController,
              expands: true,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                hintText:
                    'Introdução\n\nApresente o tema, contextualize o problema e formule sua tese...',
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(20),
                hintStyle: TextStyle(color: AppTheme.textLight),
              ),
              style: TextStyle(
                fontSize: 17,
                height: 1.8,
                color: AppTheme.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Histórico de Redações',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
        ),
        const SizedBox(height: 16),
        if (_carregandoHistorico)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_historico.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              border: Border.all(color: AppTheme.divider),
            ),
            child: Column(
              children: [
                Icon(Icons.history_edu_rounded,
                    color: AppTheme.textLight, size: 36),
                const SizedBox(height: 10),
                Text(
                  'Nenhuma redação salva ainda.\nEscreva e toque em "Salvar Redação".',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.textMid),
                ),
              ],
            ),
          )
        else
          ..._historico.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _HistoryCard(
                entry: item,
                onTap: () => _abrirRedacaoSalva(item),
              ),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.softShadow(),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryLighter,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textMid,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final EssayEntry entry;
  final VoidCallback onTap;

  const _HistoryCard({
    required this.entry,
    required this.onTap,
  });

  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppTheme.primaryLighter,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: entry.nota != null
                    ? Text(
                        '${entry.nota}',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      )
                    : Icon(Icons.description_rounded, color: AppTheme.primary),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.titulo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${entry.palavras} palavras • ${_formatarData(entry.data)}',
                    style: TextStyle(
                      color: AppTheme.textMid,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: AppTheme.textLight),
          ],
        ),
      ),
    );
  }
}