import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  static const _fotoPerfilKey = 'foto_perfil';

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _picker = ImagePicker();

  File? _imagemPerfil;
  bool _salvando = false;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarDados();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _carregarDados() async {
    final user = FirebaseAuth.instance.currentUser;

    _nomeController.text = user?.displayName ?? '';
    _emailController.text = user?.email ?? '';

    final prefs = await SharedPreferences.getInstance();
    final caminho = prefs.getString(_fotoPerfilKey);
    if (caminho != null) {
      final arquivo = File(caminho);
      if (arquivo.existsSync()) {
        _imagemPerfil = arquivo;
      }
    }

    if (!mounted) return;
    setState(() => _carregando = false);
  }

  Future<void> _selecionarImagem() async {
    try {
      final imagem = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
        maxHeight: 1200,
      );

      if (imagem == null) return;

      final arquivo = File(imagem.path);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fotoPerfilKey, imagem.path);

      setState(() => _imagemPerfil = arquivo);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto de perfil atualizada!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao selecionar imagem')),
      );
    }
  }

  Future<void> _salvar() async {
    final novoNome = _nomeController.text.trim();
    final novoEmail = _emailController.text.trim();

    setState(() => _salvando = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        if (novoNome.isNotEmpty && novoNome != user.displayName) {
          await user.updateDisplayName(novoNome);
        }

        if (novoEmail.isNotEmpty && novoEmail != user.email) {
          await user.verifyBeforeUpdateEmail(novoEmail);
        }

        await user.reload();
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dados da conta atualizados')),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: ${e.message ?? e.code}')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: $e')),
      );
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final nomeAtual = user?.displayName ?? '';
    final fotoRemota = user?.photoURL;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(title: const Text('Conta')),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _selecionarImagem,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 52,
                          backgroundColor: AppTheme.primaryLighter,
                          backgroundImage: _imagemPerfil != null
                              ? FileImage(_imagemPerfil!)
                              : (fotoRemota != null
                                  ? NetworkImage(fotoRemota)
                                  : null) as ImageProvider?,
                          child: _imagemPerfil == null && fotoRemota == null
                              ? Text(
                                  nomeAtual.isNotEmpty
                                      ? nomeAtual[0].toUpperCase()
                                      : 'U',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primary,
                                  ),
                                )
                              : null,
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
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
                            ),
                            child: Icon(
                              Icons.camera_alt_rounded,
                              color: AppTheme.primary,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Nome',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _nomeController,
                  decoration: const InputDecoration(
                    hintText: 'Seu nome',
                    prefixIcon: Icon(Icons.person_rounded),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'E-mail',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'seu@email.com',
                    prefixIcon: Icon(Icons.email_rounded),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _salvando ? null : _salvar,
                    child: _salvando
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text('Salvar'),
                  ),
                ),
              ],
            ),
    );
  }
}