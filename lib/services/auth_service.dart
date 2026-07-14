import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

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

      return userCredential.user;
    }catch (e, s) {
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
}