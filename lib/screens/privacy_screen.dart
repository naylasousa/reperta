import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool analytics = true;
  bool personalized = true;
  bool cloudBackup = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(title: const Text('Privacidade')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _switchTile(
            'Análises de uso',
            'Ajudar a melhorar o aplicativo',
            analytics,
            (v) => setState(() => analytics = v),
          ),
          _switchTile(
            'Conteúdo personalizado',
            'Sugestões baseadas nos seus estudos',
            personalized,
            (v) => setState(() => personalized = v),
          ),
          _switchTile(
            'Backup na nuvem',
            'Salvar redações e favoritos online',
            cloudBackup,
            (v) => setState(() => cloudBackup = v),
          ),
        ],
      ),
    );
  }

  Widget _switchTile(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        value: value,
        activeColor: AppTheme.primary,
        onChanged: onChanged,
      ),
    );
  }
}