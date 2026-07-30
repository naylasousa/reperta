import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firestore_service.dart';

/// Exceção "amigável" já traduzida para PT-BR, pronta para mostrar
/// direto num SnackBar sem precisar tratar código de erro na UI.
class AuthException implements Exception {
  final String mensagem;
  AuthException(this.mensagem);

  @override
  String toString() => mensagem;
}

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();

  /// Cadastro com e-mail e senha.
  /// Cria o usuário no Firebase Auth e salva os dados básicos
  /// (email, nome, data de criação) no Firestore em `usuarios/{uid}`.
  Future<User?> cadastrarComEmail({
    required String email,
    required String senha,
    String? nome,
  }) async {
    try {
      final UserCredential credencial =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: senha,
      );

      final user = credencial.user;

      if (user != null && nome != null && nome.trim().isNotEmpty) {
        await user.updateDisplayName(nome.trim());
        await user.reload();
      }

      if (user != null) {
        await _firestoreService.salvarDadosUsuario(
          uid: user.uid,
          email: user.email ?? email.trim(),
          nome: nome?.trim(),
        );
      }

      return _auth.currentUser;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mensagemDeErro(e));
    } catch (e, s) {
      print("ERRO CADASTRO EMAIL:");
      print(e);
      print(s);
      throw AuthException('Não foi possível criar sua conta. Tente novamente.');
    }
  }

  /// Login com e-mail e senha já cadastrados.
  Future<User?> entrarComEmail({
    required String email,
    required String senha,
  }) async {
    try {
      final UserCredential credencial = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: senha,
      );

      final user = credencial.user;

      // Garante que o documento do usuário existe no Firestore
      // (cobre casos de contas antigas que não tinham esse registro).
      if (user != null) {
        await _firestoreService.salvarDadosUsuario(
          uid: user.uid,
          email: user.email ?? email.trim(),
        );
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mensagemDeErro(e));
    } catch (e, s) {
      print("ERRO LOGIN EMAIL:");
      print(e);
      print(s);
      throw AuthException('Não foi possível entrar. Tente novamente.');
    }
  }

  Future<void> enviarResetSenha(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mensagemDeErro(e));
    }
  }

  Future<User?> entrarComGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();

      final GoogleSignInAccount? conta = await googleSignIn.signIn();

      if (conta == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await conta.authentication;

      final credencial = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
          await _auth.signInWithCredential(credencial);

      final user = userCredential.user;

      if (user != null) {
        await _firestoreService.salvarDadosUsuario(
          uid: user.uid,
          email: user.email ?? '',
          nome: user.displayName,
        );
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mensagemDeErro(e));
    } catch (e, s) {
      print("ERRO GOOGLE:");
      print(e);
      print(s);
      rethrow;
    }
  }

  Future<void> sair() async {
    await GoogleSignIn().signOut();
    await _auth.signOut();
  }

  /// Traduz os códigos de erro do FirebaseAuth para mensagens
  /// que fazem sentido para o usuário final.
  String _mensagemDeErro(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Esse e-mail já está cadastrado. Tente entrar em vez de criar conta.';
      case 'invalid-email':
        return 'E-mail inválido. Confira e tente novamente.';
      case 'weak-password':
        return 'Senha muito fraca. Use pelo menos 6 caracteres.';
      case 'user-not-found':
        return 'Não encontramos uma conta com esse e-mail.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'E-mail ou senha incorretos.';
      case 'user-disabled':
        return 'Essa conta foi desativada.';
      case 'too-many-requests':
        return 'Muitas tentativas. Aguarde um pouco e tente de novo.';
      case 'network-request-failed':
        return 'Sem conexão com a internet. Verifique sua rede.';
      case 'operation-not-allowed':
        return 'Login por e-mail e senha não está habilitado no momento.';
      default:
        return 'Erro ao autenticar (${e.code}). Tente novamente.';
    }
  }
}