import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  /// Cria/atualiza o documento do usuário em `usuarios/{uid}` com o
  /// e-mail (e nome, se houver). Usa merge para nunca sobrescrever
  /// outros campos (favoritos, preferências etc.) que já existam.
  Future<void> salvarDadosUsuario({
    required String uid,
    required String email,
    String? nome,
  }) async {
    final dados = <String, dynamic>{
      'email': email,
      'atualizadoEm': FieldValue.serverTimestamp(),
    };

    if (nome != null && nome.isNotEmpty) {
      dados['nome'] = nome;
    }

    final docRef = firestore.collection('usuarios').doc(uid);
    final snapshot = await docRef.get();

    if (!snapshot.exists) {
      dados['criadoEm'] = FieldValue.serverTimestamp();
    }

    await docRef.set(dados, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> carregarDadosUsuario() async {
    final snapshot = await firestore.collection('usuarios').doc(uid).get();
    return snapshot.data();
  }

  Future<void> salvarFavorito(String titulo) async {
    await firestore
        .collection('usuarios')
        .doc(uid)
        .collection('favoritos')
        .doc(titulo)
        .set({
      'titulo': titulo,
    });
  }

  Future<void> removerFavorito(String titulo) async {
    await firestore
        .collection('usuarios')
        .doc(uid)
        .collection('favoritos')
        .doc(titulo)
        .delete();
  }

  Future<List<String>> carregarFavoritos() async {

    final snapshot = await firestore
        .collection('usuarios')
        .doc(uid)
        .collection('favoritos')
        .get();

    return snapshot.docs
        .map((e) => e['titulo'] as String)
        .toList();
  }

}