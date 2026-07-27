import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../data/repertoires.dart';
import '../models/repertoire.dart';
import '../widgets/repertoire_card.dart';
import '../widgets/category_card.dart';
import '../widgets/premium_bottom_nav.dart';
import 'details_screen.dart';
import 'quiz_screen.dart';
import 'profile_screen.dart';
import 'essay_screen.dart';
import '../services/firestore_service.dart';

class HomeScreen extends StatefulWidget {
  final String nomeUsuario;

  const HomeScreen({super.key, required this.nomeUsuario});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirestoreService firestore = FirestoreService();
  int _navIndex = 0;
  @override
  void initState() {
    super.initState();
    carregarFavoritos();
  }

  final TextEditingController _searchController = TextEditingController();
  String _busca = '';
  String? _categoriaFiltro;

  List<Repertorio> get _filtrados {
    return repertorios.where((r) {
      final buscaOk =
          _busca.isEmpty ||
          r.titulo.toLowerCase().contains(_busca.toLowerCase()) ||
          r.autor.toLowerCase().contains(_busca.toLowerCase()) ||
          r.categoria.toLowerCase().contains(_busca.toLowerCase()) ||
          r.citacao.toLowerCase().contains(_busca.toLowerCase());
      final catOk = _categoriaFiltro == null || r.categoria == _categoriaFiltro;
      return buscaOk && catOk;
    }).toList();
  }

  List<Repertorio> get _favoritos =>
      repertorios.where((r) => r.isFavorito).toList();

  List<Repertorio> get _destaques {
    final marcados = repertorios.where((r) => r.destaque).toList();
    return marcados.isNotEmpty ? marcados : repertorios.take(6).toList();
  }

  Future<void> _toggleFavorito(Repertorio r) async {
    setState(() {
      r.isFavorito = !r.isFavorito;
    });

    if (r.isFavorito) {
      await firestore.salvarFavorito(r.titulo);
    } else {
      await firestore.removerFavorito(r.titulo);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> carregarFavoritos() async {
    final favoritos = await firestore.carregarFavoritos();

    setState(() {
      for (var r in repertorios) {
        r.isFavorito = favoritos.contains(r.titulo);
      }
    });
  }

  // ─── ABA DASHBOARD ───────────────────────────────────────────────
  Widget _buildDashboard() {
    final total = repertorios.length;
    final favCount = _favoritos.length;
    final categorias = getCategorias();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header com gradiente
          // ─── HEADER PREMIUM AZUL MARINHO ──────────────────────────
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0A2342), Color(0xFF163A63)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0A2342).withOpacity(0.25),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Olá, ${_primeiroNome(widget.nomeUsuario)} 👋',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Pronto para dominar a redação do ENEM?',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.82),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Logo premium
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 254, 255, 255),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(
                              255,
                              176,
                              191,
                              255,
                            ).withOpacity(0.35),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: Color.fromARGB(255, 0, 0, 0),
                        size: 28,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Estatísticas
                Row(
                  children: [
                    _StatCard(
                      valor: '$total',
                      label: 'Repertórios',
                      icone: Icons.library_books_rounded,
                    ),
                    const SizedBox(width: 12),
                    _StatCard(
                      valor: '${categorias.length}',
                      label: 'Categorias',
                      icone: Icons.category_rounded,
                    ),
                    const SizedBox(width: 12),
                    _StatCard(
                      valor: '$favCount',
                      label: 'Favoritos',
                      icone: Icons.bookmark_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Quiz rápido
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () => setState(() => _navIndex = 4),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppTheme.primaryGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  boxShadow: AppTheme.softShadow(
                    color: const Color.fromARGB(255, 0, 16, 155),
                  ),
                ),
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.quiz_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Testar conhecimento',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Quiz de repertórios e citações',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          // Explorar por categoria
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text(
                  'Explorar por Tema',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textDark,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => _navIndex = 1),
                  child: const Text(
                    'Ver todas',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.primaryLighter,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 118,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categorias.length,
              itemBuilder: (context, i) {
                final cat = categorias[i];
                final cor = AppTheme.getCategoryColor(cat);
                final icone = AppTheme.getCategoryIcon(cat);
                final qtd = repertorios.where((r) => r.categoria == cat).length;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _categoriaFiltro = cat;
                      _navIndex = 2;
                    });
                  },
                  child: Container(
                    width: 126,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.divider),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(icone, color: AppTheme.primary, size: 24),
                        ),

                        const SizedBox(height: 8),

                        Expanded(
                          child: Center(
                            child: Text(
                              cat,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textDark,
                                height: 1.05,
                              ),
                            ),
                          ),
                        ),

                        Text(
                          '$qtd itens',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppTheme.textLight,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 22),

          // Recentes
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text(
                  'Repertórios em Destaque',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textDark,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => _navIndex = 2),
                  child: const Text(
                    'Ver todos',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.primaryLighter,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ..._destaques.map(
            (r) => RepertorioCard(
              repertorio: r,
              onFavoritoToggle: () => _toggleFavorito(r),
              onTap: () => _abrirDetalhes(r),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ─── ABA CATEGORIAS ──────────────────────────────────────────────
  Widget _buildCategorias() {
    final cats = getCategorias();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Cabecalho(
          titulo: 'Categorias',
          subtitulo: 'Explore repertórios por tema',
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemCount: cats.length,
            itemBuilder: (context, index) {
              final cat = cats[index];
              final qtd = repertorios.where((r) => r.categoria == cat).length;
              return CategoriaCard(
                titulo: cat,
                icone: AppTheme.getCategoryIcon(cat),
                cor: AppTheme.getCategoryColor(cat),
                quantidade: qtd,
                onTap: () {
                  setState(() {
                    _categoriaFiltro = cat;
                    _navIndex = 2;
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── ABA REPERTÓRIOS / PESQUISA ──────────────────────────────────
  Widget _buildRepertorios() {
    return Column(
      children: [
        Container(
          color: AppTheme.cream,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Repertórios',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ),
                  if (_categoriaFiltro != null)
                    GestureDetector(
                      onTap: () => setState(() => _categoriaFiltro = null),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _categoriaFiltro!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: AppTheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _busca = v),
                style: const TextStyle(
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  hintText: 'Buscar repertório, autor ou tema...',
                  hintStyle: const TextStyle(
                    color: AppTheme.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.primary,
                    size: 24,
                  ),
                  suffixIcon: _busca.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppTheme.primary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _busca = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide(color: AppTheme.divider, width: 1.2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(
                      color: AppTheme.primary,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 34,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _Chip(
                      label: 'Todos',
                      selecionado: _categoriaFiltro == null,
                      onTap: () => setState(() => _categoriaFiltro = null),
                    ),
                    ...getCategorias().map(
                      (cat) => _Chip(
                        label: cat,
                        selecionado: _categoriaFiltro == cat,
                        onTap: () => setState(
                          () => _categoriaFiltro = _categoriaFiltro == cat
                              ? null
                              : cat,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${_filtrados.length} resultado${_filtrados.length != 1 ? 's' : ''}',
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        Expanded(
          child: _filtrados.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 56,
                        color: AppTheme.divider,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Nenhum resultado encontrado',
                        style: TextStyle(color: AppTheme.textLight),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 20),
                  itemCount: _filtrados.length,
                  itemBuilder: (context, index) {
                    final r = _filtrados[index];
                    return RepertorioCard(
                      repertorio: r,
                      onFavoritoToggle: () => _toggleFavorito(r),
                      onTap: () => _abrirDetalhes(r),
                    );
                  },
                ),
        ),
      ],
    );
  }

  // ─── ABA FAVORITOS ───────────────────────────────────────────────
  Widget _buildFavoritos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Cabecalho(
          titulo: 'Favoritos',
          subtitulo: _favoritos.isEmpty
              ? 'Salve repertórios para revisão rápida'
              : '${_favoritos.length} repertório${_favoritos.length != 1 ? 's' : ''} salvos',
        ),
        Expanded(
          child: _favoritos.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppTheme.creamDark,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.bookmark_border_rounded,
                          size: 48,
                          color: AppTheme.primaryLighter,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Nenhum favorito ainda',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Toque em 🔖 em qualquer\nrepertório para salvar aqui.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.textLight,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 20),
                  itemCount: _favoritos.length,
                  itemBuilder: (context, index) {
                    final r = _favoritos[index];
                    return RepertorioCard(
                      repertorio: r,
                      onFavoritoToggle: () => _toggleFavorito(r),
                      onTap: () => _abrirDetalhes(r),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _abrirDetalhes(Repertorio r) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalhesScreen(
          repertorio: r,
          onFavoritoToggle: () => _toggleFavorito(r),
        ),
      ),
    ).then((_) => setState(() {}));
  }

  String _primeiroNome(String nome) {
    final partes = nome.split(' ');
    final primeiro = partes.first;
    if (primeiro.length > 12) return primeiro.substring(0, 12);
    return primeiro;
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildDashboard(),
      _buildCategorias(),
      _buildRepertorios(),
      _buildFavoritos(),
      const QuizScreen(),
      const EssayScreen(),
      ProfileScreen(nomeUsuario: widget.nomeUsuario),
    ];

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            final slide = Tween<Offset>(
              begin: const Offset(0, 0.02),
              end: Offset.zero,
            ).animate(animation);
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(position: slide, child: child),
            );
          },
          child: KeyedSubtree(
            key: ValueKey<int>(_navIndex),
            child: screens[_navIndex],
          ),
        ),
      ),
      bottomNavigationBar: PremiumBottomNav(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        items: const [
          NavItemData(
            icon: Icons.dashboard_outlined,
            selectedIcon: Icons.dashboard_rounded,
            label: 'Início',
          ),
          NavItemData(
            icon: Icons.category_outlined,
            selectedIcon: Icons.category_rounded,
            label: 'Categorias',
          ),
          NavItemData(
            icon: Icons.search_outlined,
            selectedIcon: Icons.search_rounded,
            label: 'Repertórios',
          ),
          NavItemData(
            icon: Icons.bookmark_outline,
            selectedIcon: Icons.bookmark_rounded,
            label: 'Favoritos',
          ),
          NavItemData(
            icon: Icons.quiz_outlined,
            selectedIcon: Icons.quiz_rounded,
            label: 'Quiz',
          ),
          NavItemData(
            icon: Icons.edit_note_outlined,
            selectedIcon: Icons.edit_note,
            label: 'Redação',
          ),
          NavItemData(
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

// ─── Widgets auxiliares ────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String valor;
  final String label;
  final IconData icone;

  const _StatCard({
    required this.valor,
    required this.label,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icone, color: AppTheme.accentLight, size: 20),
            const SizedBox(height: 6),
            Text(
              valor,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Cabecalho extends StatelessWidget {
  final String titulo;
  final String subtitulo;

  const _Cabecalho({required this.titulo, required this.subtitulo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppTheme.textDark,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitulo,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppTheme.textLight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selecionado;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: selecionado
              ? const LinearGradient(
                  colors: [Color(0xFF0A2342), Color(0xFF163A63)],
                )
              : null,
          color: selecionado ? null : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selecionado ? Colors.transparent : AppTheme.divider,
            width: 1.2,
          ),
          boxShadow: selecionado
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.22),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: selecionado ? Colors.white : AppTheme.textMid,
          ),
        ),
      ),
    );
  }
}
