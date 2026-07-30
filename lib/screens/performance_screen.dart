import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../core/theme/app_theme.dart';
import '../services/draft_service.dart';
import '../services/firestore_service.dart';

class PerformanceScreen extends StatefulWidget {
  const PerformanceScreen({super.key});

  @override
  State<PerformanceScreen> createState() => _PerformanceScreenState();
}

class _PerformanceScreenState extends State<PerformanceScreen> {
  static const _metasKey = 'metas_semana';

  final DraftService _draftService = DraftService();
  final FirestoreService _firestoreService = FirestoreService();

  bool _carregando = true;
  int _totalFavoritos = 0;
  int _totalRedacoes = 0;
  int? _melhorNota;

  final List<String> _metasPadrao = const [
    'Estudar 15 repertórios',
    'Fazer 3 quizzes',
    'Escrever 2 redações',
    'Revisar citações favoritas',
  ];
  Map<String, bool> _metas = {};

  @override
  void initState() {
    super.initState();
    _carregarTudo();
  }

  Future<void> _carregarTudo() async {
    // Favoritos só existem para quem está logado (visitante não tem uid).
    int favoritos = 0;
    if (FirebaseAuth.instance.currentUser != null) {
      try {
        favoritos = (await _firestoreService.carregarFavoritos()).length;
      } catch (_) {
        favoritos = 0;
      }
    }

    final historico = await _draftService.loadHistory();
    final notas = historico.where((e) => e.nota != null).map((e) => e.nota!);

    await _carregarMetas();

    if (!mounted) return;
    setState(() {
      _totalFavoritos = favoritos;
      _totalRedacoes = historico.length;
      _melhorNota = notas.isEmpty ? null : notas.reduce((a, b) => a > b ? a : b);
      _carregando = false;
    });
  }

  Future<void> _carregarMetas() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_metasKey);

    Map<String, bool> salvas = {};
    if (raw != null) {
      try {
        salvas = Map<String, bool>.from(jsonDecode(raw) as Map);
      } catch (_) {}
    }

    _metas = {
      for (final m in _metasPadrao) m: salvas[m] ?? false,
    };
  }

  Future<void> _alternarMeta(String meta, bool valor) async {
    setState(() => _metas[meta] = valor);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_metasKey, jsonEncode(_metas));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Desempenho'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _carregarTudo,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _summaryCard(),
                  const SizedBox(height: AppTheme.spaceXl),
                  Text(
                    'Seus números',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _progressCard(
                    'Repertórios favoritados',
                    _totalFavoritos,
                    Icons.menu_book_rounded,
                  ),
                  const SizedBox(height: 12),
                  _progressCard(
                    'Redações salvas',
                    _totalRedacoes,
                    Icons.edit_note_rounded,
                  ),
                  const SizedBox(height: AppTheme.spaceXl),
                  Text(
                    'Metas da semana',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Marque o que você já concluiu — é só seu controle pessoal.',
                    style: TextStyle(color: AppTheme.textMid, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  ..._metasPadrao.map(
                    (m) => _goalTile(m, _metas[m] ?? false),
                  ),
                  const SizedBox(height: AppTheme.spaceXl),
                  if (_melhorNota != null) _bestScoreCard(),
                ],
              ),
            ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryLight],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXl + 2),
      ),
      child: Column(
        children: [
          const Text(
            'Resumo',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Seu progresso no Reperta+',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _Metric(value: '$_totalFavoritos', label: 'Favoritos'),
              _Metric(value: '$_totalRedacoes', label: 'Redações'),
              _Metric(
                value: _melhorNota != null ? '$_melhorNota' : '—',
                label: 'Melhor nota',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _progressCard(String label, int total, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: AppTheme.softShadow(),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryLighter,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppTheme.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
          Text(
            '$total',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _goalTile(String text, bool done) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd + 2),
      ),
      child: CheckboxListTile(
        value: done,
        activeColor: AppTheme.primary,
        onChanged: (v) => _alternarMeta(text, v ?? false),
        title: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: done ? TextDecoration.lineThrough : null,
            color: done ? AppTheme.textLight : AppTheme.textDark,
          ),
        ),
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }

  Widget _bestScoreCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl - 2),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        children: [
          Icon(
            Icons.emoji_events_rounded,
            color: AppTheme.primary,
            size: 42,
          ),
          const SizedBox(height: 12),
          const Text(
            'Melhor desempenho',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Sua melhor nota registrada até agora é $_melhorNota, em uma redação salva no histórico.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.textMid),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String value;
  final String label;

  const _Metric({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}