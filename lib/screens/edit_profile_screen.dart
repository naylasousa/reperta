import 'package:flutter/material.dart';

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

      appBar: AppBar(

        title: const Text("Editar Perfil"),

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: nome,

              decoration: const InputDecoration(

                labelText: "Nome",

              ),

            ),

            const SizedBox(height: 20),

            TextField(

              controller: email,

              decoration: const InputDecoration(

                labelText: "Email",

              ),

            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: () {

                ScaffoldMessenger.of(context).showSnackBar(

                  const SnackBar(

                    content: Text("Perfil atualizado"),

                  ),

                );

              },

              child: const Text("Salvar"),

            )

          ],

        ),

      ),

    );

  }

}