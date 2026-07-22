import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(title: const Text('Conta')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _tile(Icons.person_rounded, 'Nome', 'Editar nome do usuário'),
          _tile(Icons.email_rounded, 'E-mail', 'Conta conectada ao Firebase'),
          _tile(Icons.photo_camera_rounded, 'Foto de perfil', 'Alterar imagem'),
          _tile(Icons.lock_rounded, 'Senha', 'Alterar credenciais'),
          _tile(Icons.download_rounded, 'Exportar dados', 'Baixar informações da conta'),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        leading: Icon(icon, color: AppTheme.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}