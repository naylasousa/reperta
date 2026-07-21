import 'package:flutter/material.dart';
import 'dart:math';
import '../core/theme/app_theme.dart';
import '../data/repertoires.dart';
import '../models/repertoire.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<_Pergunta> _perguntas;
  int _atual = 0;
  int _acertos = 0;
  int? _respostaSelecionada;
  bool _respondeu = false;
  bool _finalizado = false;
  late AnimationController _progressAnim;
  late Animation<double> _progressValue;

  @override
  void initState() {
    super.initState();
    _progressAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _progressValue = Tween<double>(begin: 0, end: 0).animate(_progressAnim);
    _iniciarQuiz();
  }

  @override
  void dispose() {
    _progressAnim.dispose();
    super.dispose();
  }

  void _iniciarQuiz() {
    final rng = Random();
    final embaralhados = List<Repertorio>.from(repertorios)..shuffle(rng);
    final selecionados = embaralhados.take(6).toList();

    _perguntas = selecionados.map((r) {
      final outrosAutores =
          repertorios
              .where((x) => x.id != r.id)
              .map((x) => x.autor)
              .toSet()
              .toList()
            ..shuffle(rng);
      final opcoes = [r.autor, ...outrosAutores.take(3)]..shuffle(rng);
      final correta = opcoes.indexOf(r.autor);
      return _Pergunta(
        citacao: r.citacao,
        opcoes: opcoes,
        correta: correta,
        titulo: r.titulo,
        categoria: r.categoria,
      );
    }).toList();

    setState(() {
      _atual = 0;
      _acertos = 0;
      _respostaSelecionada = null;
      _respondeu = false;
      _finalizado = false;
    });
    _atualizarProgress();
  }

  void _atualizarProgress() {
    final novoValor = (_atual + 1) / _perguntas.length;
    _progressValue = Tween<double>(
      begin: _progressValue.value,
      end: novoValor,
    ).animate(CurvedAnimation(parent: _progressAnim, curve: Curves.easeInOut));
    _progressAnim.forward(from: 0);
  }

  void _responder(int indice) {
    if (_respondeu) return;
    setState(() {
      _respostaSelecionada = indice;
      _respondeu = true;
      if (indice == _perguntas[_atual].correta) _acertos++;
    });
  }

  void _proxima() {
    if (_atual < _perguntas.length - 1) {
      setState(() {
        _atual++;
        _respostaSelecionada = null;
        _respondeu = false;
      });
      _atualizarProgress();
    } else {
      setState(() => _finalizado = true);
    }
  }

  Widget _buildResultado() {
    final porcentagem = (_acertos / _perguntas.length * 100).round();
    final excelente = porcentagem >= 80;
    final bom = porcentagem >= 60;
    final cor = excelente
        ? const Color(0xFF2E8B57)
        : bom
        ? AppTheme.accent
        : const Color(0xFFB03A2E);
    final emoji = excelente
        ? '🏆'
        : bom
        ? '👍'
        : '📚';
    final msg = excelente
        ? 'Excelente! Você domina os repertórios!'
        : bom
        ? 'Bom trabalho! Continue praticando!'
        : 'Continue estudando, você vai melhorar!';

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Troféu
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: cor.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: cor.withOpacity(0.3), width: 3),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 52)),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '$porcentagem%',
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w900,
                color: cor,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$_acertos de ${_perguntas.length} corretas',
              style: const TextStyle(
                fontSize: 16,
                color: AppTheme.textMid,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: cor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                msg,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: cor,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Barras por pergunta
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Seu desempenho',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_perguntas.length, (i) {
                final acertou = i < _perguntas.length; // simplificado para demo
                return Expanded(
                  child: Container(
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: i < _acertos
                          ? const Color(0xFF2E8B57)
                          : const Color(0xFFB03A2E).withOpacity(0.4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _iniciarQuiz,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Tentar novamente'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quiz',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textDark,
                ),
              ),
              const Text(
                'Teste seus conhecimentos sobre autores e obras',
                style: TextStyle(fontSize: 13, color: AppTheme.textLight),
              ),
              const SizedBox(height: 14),
              if (!_finalizado) ...[
                Row(
                  children: [
                    Text(
                      'Questão ${_atual + 1} / ${_perguntas.length}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textMid,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E8B57).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$_acertos acerto${_acertos != 1 ? 's' : ''}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2E8B57),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                AnimatedBuilder(
                  animation: _progressValue,
                  builder: (_, __) => LinearProgressIndicator(
                    value: _progressValue.value,
                    minHeight: 5,
                    backgroundColor: AppTheme.divider,
                    valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
              const SizedBox(height: 12),
            ],
          ),
        ),

        Expanded(
          child: _finalizado
              ? _buildResultado()
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Categoria badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.getCategoryColor(
                            _perguntas[_atual].categoria,
                          ).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              AppTheme.getCategoryIcon(
                                _perguntas[_atual].categoria,
                              ),
                              size: 13,
                              color: AppTheme.getCategoryColor(
                                _perguntas[_atual].categoria,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              _perguntas[_atual].categoria,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getCategoryColor(
                                  _perguntas[_atual].categoria,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Citação
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.divider),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.help_outline_rounded,
                                  size: 16,
                                  color: AppTheme.primaryLighter,
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  'De quem é esta citação?',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.primaryLighter,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '"${_perguntas[_atual].citacao}"',
                              style: const TextStyle(
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                height: 1.65,
                                color: AppTheme.textDark,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '— ${_perguntas[_atual].titulo}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.textLight,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        'Escolha o autor:',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Opções
                      ..._perguntas[_atual].opcoes.asMap().entries.map((e) {
                        final i = e.key;
                        final opcao = e.value;
                        Color? corBg;
                        Color? corBorder;
                        Color? corTexto;
                        IconData? icone;

                        if (_respondeu) {
                          if (i == _perguntas[_atual].correta) {
                            corBg = const Color(0xFF2E8B57).withOpacity(0.08);
                            corBorder = const Color(0xFF2E8B57);
                            corTexto = const Color(0xFF2E8B57);
                            icone = Icons.check_circle_rounded;
                          } else if (i == _respostaSelecionada) {
                            corBg = const Color(0xFFB03A2E).withOpacity(0.08);
                            corBorder = const Color(0xFFB03A2E);
                            corTexto = const Color(0xFFB03A2E);
                            icone = Icons.cancel_rounded;
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GestureDetector(
                            onTap: () => _responder(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: corBg ?? Colors.white,
                                borderRadius: BorderRadius.circular(13),
                                border: Border.all(
                                  color: corBorder ?? AppTheme.divider,
                                  width: corBorder != null ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: (corBg ?? AppTheme.creamDark),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + i),
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: corTexto ?? AppTheme.textMid,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      opcao,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: corTexto ?? AppTheme.textDark,
                                      ),
                                    ),
                                  ),
                                  if (icone != null)
                                    Icon(icone, color: corTexto, size: 22),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),

                      if (_respondeu) ...[
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _proxima,
                            child: Text(
                              _atual < _perguntas.length - 1
                                  ? 'Próxima pergunta →'
                                  : 'Ver resultado',
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _Pergunta {
  final String citacao;
  final List<String> opcoes;
  final int correta;
  final String titulo;
  final String categoria;

  _Pergunta({
    required this.citacao,
    required this.opcoes,
    required this.correta,
    required this.titulo,
    required this.categoria,
  });
}
