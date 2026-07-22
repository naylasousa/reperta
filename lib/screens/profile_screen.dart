import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../core/theme/app_theme.dart';
import '../main.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  final String nomeUsuario;

  const ProfileScreen({super.key, required this.nomeUsuario});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  File? _imagemPerfil;
final ImagePicker _picker = ImagePicker();
  late Animation<double> _fadeAnimation;

  bool notificacoes = true;
  bool temaEscuro = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward();
    _carregarImagemPerfil();
  }
  Future<void> _selecionarImagem() async {
  try {
    final XFile? imagem = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1200,
      maxHeight: 1200,
    );

    if (imagem != null) {
      final arquivo = File(imagem.path);

      // Salva o caminho da imagem
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('foto_perfil', imagem.path);

      setState(() {
        _imagemPerfil = arquivo;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Foto de perfil atualizada!'),
          backgroundColor: AppTheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Erro ao selecionar imagem'),
      ),
    );
  }
}

Future<void> _carregarImagemPerfil() async {
  final prefs = await SharedPreferences.getInstance();
  final caminho = prefs.getString('foto_perfil');

  if (caminho != null) {
    final arquivo = File(caminho);

    if (arquivo.existsSync()) {
      setState(() {
        _imagemPerfil = arquivo;
      });
    }
  }
}

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final nome = user?.displayName ?? widget.nomeUsuario;
    final foto = user?.photoURL;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 28),
                      _buildProfileCard(nome, foto),
                      const SizedBox(height: 24),
                      _buildStatsSection(),
                      const SizedBox(height: 24),
                      _buildProgressSection(),
                      const SizedBox(height: 28),
                      _buildSettingsSection(),
                      const SizedBox(height: 24),
                      _buildSupportSection(),
                      const SizedBox(height: 24),
                      _buildLogoutButton(),
                      const SizedBox(height: 40),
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
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Meu Perfil',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.primaryLighter,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(Icons.settings_rounded, color: AppTheme.primary),
        ),
      ],
    );
  }

  Widget _buildProfileCard(String nome, String? foto) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
  Hero(
  tag: 'profile_avatar',
  child: Stack(
    children: [
      GestureDetector(
        onTap: _selecionarImagem,
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 52,
            backgroundColor: Colors.white,
            backgroundImage: _imagemPerfil != null
                ? FileImage(_imagemPerfil!)
                : (foto != null ? NetworkImage(foto) : null)
                    as ImageProvider?,
            child: _imagemPerfil == null && foto == null
                ? Text(
                    nome.isNotEmpty
                        ? nome[0].toUpperCase()
                        : 'U',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  )
                : null,
          ),
        ),
      ),

      // Botão de câmera
      Positioned(
        right: 0,
        bottom: 0,
        child: GestureDetector(
          onTap: _selecionarImagem,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.primary,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.camera_alt_rounded,
              color: AppTheme.primary,
              size: 18,
            ),
          ),
        ),
      ),
    ],
  ),
),
          const SizedBox(height: 16),
          Text(
            nome,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Nível 7 • Exploradora de Repertórios',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildLevelProgress(),
        ],
      ),
    );
  }

  Widget _buildLevelProgress() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Progresso do nível', style: TextStyle(color: Colors.white70)),
            Text(
              '78%',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 0.78),
          duration: const Duration(milliseconds: 900),
          builder: (context, value, child) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Row(
      children: const [
        Expanded(
          child: _StatCard(
            icon: Icons.menu_book_rounded,
            value: '128',
            label: 'Repertórios',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.edit_note_rounded,
            value: '34',
            label: 'Redações',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.emoji_events_rounded,
            value: '920',
            label: 'Melhor nota',
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSection() {
    return _SectionCard(
      title: 'Desempenho de Estudos',
      child: Column(
        children: [
          _ProgressItem(label: 'Repertórios estudados', progress: 0.82),
          const SizedBox(height: 16),
          _ProgressItem(label: 'Quizzes concluídos', progress: 0.65),
          const SizedBox(height: 16),
          _ProgressItem(label: 'Competências da redação', progress: 0.74),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return _SectionCard(
      title: 'Configurações',
      child: Column(
        children: [
          _SettingsTile(
            icon: Icons.analytics_rounded,
            title: 'Desempenho de estudos',
            subtitle: 'Veja seu progresso e metas',
            onTap: () => Navigator.pushNamed(context, '/performance'),
          ),
          const Divider(height: 1),
          _SettingsTile(
            icon: Icons.person_rounded,
            title: 'Conta',
            subtitle: 'Editar perfil e informações',
            onTap: () => Navigator.pushNamed(context, '/account'),
          ),
          const Divider(height: 1),
          _SettingsTile(
            icon: Icons.security_rounded,
            title: 'Privacidade',
            subtitle: 'Gerenciar permissões',
            onTap: () => Navigator.pushNamed(context, '/privacy'),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return _SectionCard(
      title: 'Suporte',
      child: Column(
        children: [
          _SettingsTile(
            icon: Icons.help_rounded,
            title: 'Central de Ajuda',
            subtitle: 'Perguntas frequentes',
            onTap: () => Navigator.pushNamed(context, '/help'),
          ),

          const Divider(height: 1),

          _SettingsTile(
            icon: Icons.info_rounded,
            title: 'Sobre o Reperta+',
            subtitle: 'Versão 1.0.0',
            onTap: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
        },
        icon: const Icon(Icons.logout_rounded),
        label: const Text(
          'Sair da conta',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.red.shade400,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: Colors.red.shade100),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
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
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppTheme.textMid),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppTheme.primaryLighter,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: AppTheme.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing:
          trailing ??
          Icon(Icons.chevron_right_rounded, color: AppTheme.textLight),
      onTap: onTap,
    );
  }
}

class _ProgressItem extends StatelessWidget {
  final String label;
  final double progress;

  const _ProgressItem({required this.label, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                color: AppTheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AppTheme.primaryLighter,
            valueColor: AlwaysStoppedAnimation(AppTheme.primary),
          ),
        ),
      ],
    );
  }
}
