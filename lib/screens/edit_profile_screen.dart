import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nome = TextEditingController();

  final email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Editar Perfil")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nome,

              decoration: const InputDecoration(labelText: "Nome"),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: email,

              decoration: const InputDecoration(labelText: "Email"),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                final novoNome = nome.text.trim();
                final novoEmail = email.text.trim();

                try {
                  final user = FirebaseAuth.instance.currentUser;

                  if (user != null) {
                    await user.updateDisplayName(novoNome);
                    await user.reload();

                    final atualizado = FirebaseAuth.instance.currentUser;

                    print("ANTES: ${user.displayName}");
                    print("DEPOIS: ${atualizado?.displayName}");

                    if (novoEmail.isNotEmpty && novoEmail != user.email) {
                      await user.verifyBeforeUpdateEmail(novoEmail);
                    }
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Perfil atualizado")),
                  );

                  Navigator.pop(context);
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Erro: $e")));
                }
              },

              child: const Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}
