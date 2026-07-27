import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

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