import 'package:flutter/material.dart';
import '../services/draft_service.dart';

class EssayScreen extends StatefulWidget {
  const EssayScreen({super.key});

  @override
  State<EssayScreen> createState() => _EssayScreenState();
}

class _EssayScreenState extends State<EssayScreen> {

  final controller = TextEditingController();

  final draft = DraftService();

  int palavras = 0;
  int caracteres = 0;

  @override
  void initState() {
    super.initState();
    carregar();

    controller.addListener(() {
      atualizarContadores();
    });
  }

  Future carregar() async {
    controller.text = await draft.loadDraft();
    atualizarContadores();
  }

  void atualizarContadores() {

    caracteres = controller.text.length;

    palavras = controller.text
        .trim()
        .split(RegExp(r"\s+"))
        .where((e) => e.isNotEmpty)
        .length;

    setState(() {});
  }

  Future salvar() async {

    await draft.saveDraft(controller.text);

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(
        content: Text("Rascunho salvo com sucesso!"),
      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(

        title: const Text("Minha Redação"),

        actions: [

          IconButton(

            onPressed: salvar,

            icon: const Icon(Icons.save),

          )

        ],

      ),

      body: Padding(

        padding: const EdgeInsets.all(15),

        child: Column(

          children: [

            Card(

              elevation: 3,

              child: Padding(

                padding: const EdgeInsets.all(15),

                child: TextField(

                  decoration: const InputDecoration(

                    hintText: "Título da redação",

                    border: InputBorder.none,

                  ),

                ),

              ),

            ),

            const SizedBox(height: 15),

            Expanded(

              child: Card(

                elevation: 5,

                child: Stack(

                  children: [

                    ListView.builder(

                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: 60,

                      itemBuilder: (context,index){

                        return Container(

                          height: 34,

                          decoration: const BoxDecoration(

                            border: Border(

                              bottom: BorderSide(

                                color: Color(0xffdddddd),

                              ),

                            ),

                          ),

                        );

                      },

                    ),

                    TextField(

                      controller: controller,

                      expands: true,

                      maxLines: null,

                      keyboardType: TextInputType.multiline,

                      decoration: const InputDecoration(

                        border: InputBorder.none,

                        contentPadding: EdgeInsets.all(18),

                        hintText: "Comece sua redação...",

                      ),

                      style: const TextStyle(

                        fontSize: 18,

                        height: 1.9,

                      ),

                    ),

                  ],

                ),

              ),

            ),

            const SizedBox(height: 10),

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text("Palavras: $palavras"),

                Text("Caracteres: $caracteres"),

              ],

            ),

            const SizedBox(height: 15),

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton.icon(

                onPressed: salvar,

                icon: const Icon(Icons.save),

                label: const Text("Salvar Rascunho"),

              ),

            ),

          ],

        ),

      ),

    );

  }

}