import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool temaEscuro = false;
  bool notificacoes = true;
  bool lembreteEstudo = true;
  bool sincronizacao = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionTitle('Aparência'),
          _settingsCard([
            _switchTile(
              icon: Icons.palette_rounded,
              title: 'Tema escuro',
              value: temaEscuro,
              onChanged: (v) => setState(() => temaEscuro = v),
            ),
          ]),
          const SizedBox(height: 20),
          _sectionTitle('Notificações'),
          _settingsCard([
            _switchTile(
              icon: Icons.notifications_rounded,
              title: 'Notificações',
              value: notificacoes,
              onChanged: (v) => setState(() => notificacoes = v),
            ),
            const Divider(height: 1),
            _switchTile(
              icon: Icons.alarm_rounded,
              title: 'Lembrete de estudo',
              value: lembreteEstudo,
              onChanged: (v) => setState(() => lembreteEstudo = v),
            ),
          ]),
          const SizedBox(height: 20),
          _sectionTitle('Conta'),
          _settingsCard([
            _actionTile(
              icon: Icons.person_rounded,
              title: 'Editar perfil',
              subtitle: 'Alterar nome e foto',
            ),
            const Divider(height: 1),
            _actionTile(
              icon: Icons.lock_rounded,
              title: 'Alterar senha',
              subtitle: 'Atualizar credenciais',
            ),
            const Divider(height: 1),
            _switchTile(
              icon: Icons.cloud_sync_rounded,
              title: 'Sincronização automática',
              value: sincronizacao,
              onChanged: (v) => setState(() => sincronizacao = v),
            ),
          ]),
          const SizedBox(height: 20),
          _sectionTitle('Aplicativo'),
          _settingsCard([
            _actionTile(
              icon: Icons.storage_rounded,
              title: 'Limpar cache',
              subtitle: 'Liberar espaço do aplicativo',
            ),
            const Divider(height: 1),
            _actionTile(
              icon: Icons.info_rounded,
              title: 'Versão',
              subtitle: 'Reperta+ 1.0.0',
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
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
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
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      leading: _iconBox(icon),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {},
    );
  }

  Widget _iconBox(IconData icon) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: AppTheme.primaryLighter,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: AppTheme.primary),
    );
  }
}