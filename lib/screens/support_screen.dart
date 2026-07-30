import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_theme.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  static const _emailSuporte = 'suporte@reperta.com';

  Future<void> _abrirEmail(
    BuildContext context, {
    required String assunto,
  }) async {
    final uri = Uri(
      scheme: 'mailto',
      path: _emailSuporte,
      query: 'subject=${Uri.encodeComponent(assunto)}',
    );

    final abriu = await launchUrl(uri);

    if (!abriu && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Não encontramos um app de e-mail. Escreva para $_emailSuporte.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Suporte'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryLight],
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusXl),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.support_agent_rounded,
                  color: Colors.white,
                  size: 56,
                ),
                SizedBox(height: 16),
                Text(
                  'Como podemos ajudar?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Encontre respostas rápidas ou entre em contato com nossa equipe.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _supportCard(
            icon: Icons.help_outline_rounded,
            title: 'Perguntas Frequentes',
            subtitle: 'Dúvidas sobre repertórios, quizzes e redação',
            onTap: () => Navigator.pushNamed(context, '/help'),
          ),
          const SizedBox(height: 12),
          _supportCard(
            icon: Icons.chat_bubble_outline_rounded,
            title: 'Falar com o suporte',
            subtitle: 'Envie uma mensagem para nossa equipe',
            onTap: () => _abrirEmail(context, assunto: 'Fale conosco - Reperta+'),
          ),
          const SizedBox(height: 12),
          _supportCard(
            icon: Icons.bug_report_outlined,
            title: 'Reportar problema',
            subtitle: 'Encontrou um erro no aplicativo?',
            onTap: () => _abrirEmail(context, assunto: 'Reportar problema - Reperta+'),
          ),
          const SizedBox(height: 12),
          _supportCard(
            icon: Icons.lightbulb_outline_rounded,
            title: 'Enviar sugestão',
            subtitle: 'Ajude a melhorar o Reperta+',
            onTap: () => _abrirEmail(context, assunto: 'Sugestão - Reperta+'),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              border: Border.all(color: AppTheme.divider),
            ),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Contato',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => _abrirEmail(context, assunto: 'Fale conosco - Reperta+'),
                  child: const Row(
                    children: [
                      Icon(Icons.email_rounded, color: AppTheme.primary),
                      SizedBox(width: 10),
                      Text(_emailSuporte),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.schedule_rounded, color: AppTheme.primary),
                    SizedBox(width: 10),
                    Text('Seg a Sex • 8h às 18h'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _supportCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.softShadow(),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppTheme.primaryLighter,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: AppTheme.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}