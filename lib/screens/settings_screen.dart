import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';
import '../main.dart';
import '../services/auth_service.dart';
import '../services/draft_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _notificacoesKey = 'pref_notificacoes';
  static const _lembreteKey = 'pref_lembrete_estudo';
  static const _sincronizacaoKey = 'pref_sincronizacao';

  final AuthService _authService = AuthService();

  bool _carregando = true;
  bool notificacoes = true;
  bool lembreteEstudo = true;
  bool sincronizacao = true;

  @override
  void initState() {
    super.initState();
    _carregarPreferencias();
  }

  Future<void> _carregarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificacoes = prefs.getBool(_notificacoesKey) ?? true;
      lembreteEstudo = prefs.getBool(_lembreteKey) ?? true;
      sincronizacao = prefs.getBool(_sincronizacaoKey) ?? true;
      _carregando = false;
    });
  }

  Future<void> _salvarPreferencia(String key, bool valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, valor);
  }

  Future<void> _alterarSenha() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null || user.email == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Você precisa estar logado com e-mail para alterar a senha.'),
        ),
      );
      return;
    }

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Alterar senha'),
        content: Text(
          'Vamos enviar um link de redefinição de senha para ${user.email}. Tudo bem?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Enviar link'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await _authService.enviarResetSenha(user.email!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Link enviado para ${user.email}.')),
      );
    } on AuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _limparCache() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Limpar cache'),
        content: const Text(
          'Isso remove apenas o rascunho de redação não salvo. Suas redações já salvas no histórico e seus favoritos não são afetados.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Limpar'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await DraftService().deleteDraft();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cache limpo com sucesso.')),
    );
  }

  Future<void> _sair() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: const Text('Sair da conta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sair'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await _authService.sair();

    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _sectionTitle('Notificações'),
                _settingsCard([
                  _switchTile(
                    icon: Icons.notifications_rounded,
                    title: 'Notificações',
                    value: notificacoes,
                    onChanged: (v) {
                      setState(() => notificacoes = v);
                      _salvarPreferencia(_notificacoesKey, v);
                    },
                  ),
                  const Divider(height: 1),
                  _switchTile(
                    icon: Icons.alarm_rounded,
                    title: 'Lembrete de estudo',
                    value: lembreteEstudo,
                    onChanged: (v) {
                      setState(() => lembreteEstudo = v);
                      _salvarPreferencia(_lembreteKey, v);
                    },
                  ),
                ]),
                const SizedBox(height: 20),
                _sectionTitle('Conta'),
                _settingsCard([
                  _actionTile(
                    icon: Icons.person_rounded,
                    title: 'Editar perfil',
                    subtitle: 'Alterar nome e foto',
                    onTap: () => Navigator.pushNamed(context, '/editProfile'),
                  ),
                  const Divider(height: 1),
                  _actionTile(
                    icon: Icons.lock_rounded,
                    title: 'Alterar senha',
                    subtitle: 'Enviar link de redefinição por e-mail',
                    onTap: _alterarSenha,
                  ),
                  const Divider(height: 1),
                  _switchTile(
                    icon: Icons.cloud_sync_rounded,
                    title: 'Sincronização automática',
                    value: sincronizacao,
                    onChanged: (v) {
                      setState(() => sincronizacao = v);
                      _salvarPreferencia(_sincronizacaoKey, v);
                    },
                  ),
                ]),
                const SizedBox(height: 20),
                _sectionTitle('Aplicativo'),
                _settingsCard([
                  _actionTile(
                    icon: Icons.storage_rounded,
                    title: 'Limpar cache',
                    subtitle: 'Remover rascunho não salvo',
                    onTap: _limparCache,
                  ),
                  const Divider(height: 1),
                  _actionTile(
                    icon: Icons.info_rounded,
                    title: 'Versão',
                    subtitle: 'Reperta+ 1.0.0',
                    onTap: null,
                  ),
                ]),
                const SizedBox(height: 20),
                _settingsCard([
                  _actionTile(
                    icon: Icons.logout_rounded,
                    title: 'Sair da conta',
                    subtitle: 'Encerrar sessão neste dispositivo',
                    onTap: _sair,
                    destructive: true,
                  ),
                ]),
              ],
            ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: AppTheme.textDark,
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl - 4),
        boxShadow: AppTheme.softShadow(),
      ),
      child: Column(children: children),
    );
  }

  Widget _switchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      leading: _iconBox(icon),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      trailing: Switch(
        value: value,
        activeColor: AppTheme.primary,
        onChanged: onChanged,
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    bool destructive = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      leading: _iconBox(icon, destructive: destructive),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: destructive ? Colors.red.shade400 : null,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: onTap == null ? null : const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }

  Widget _iconBox(IconData icon, {bool destructive = false}) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: destructive ? Colors.red.withOpacity(0.1) : AppTheme.primaryLighter,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: destructive ? Colors.red.shade400 : AppTheme.primary),
    );
  }
}