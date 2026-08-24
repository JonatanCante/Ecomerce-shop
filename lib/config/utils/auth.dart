import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String?> createAccount(
      String correo, String pass, String nombre) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: correo,
        password: pass,
      );

      // Actualiza el nombre del usuario
      await userCredential.user?.updateDisplayName(nombre);

      print(userCredential.user);
      return userCredential.user?.uid;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('La contraseña es demasiado débil');
        return 'weak-password';
      } else if (e.code == 'email-already-in-use') {
        print('La cuenta ya existe para ese email');
        return 'email-already-in-use';
      }
    } catch (e) {
      print(e);
      return 'unknown-error';
    }
  }

  Future<String?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final a = userCredential.user;
      if (a?.uid != null) {
        return a?.uid;
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
        return 'user-not-found';
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
        return 'wrong-password';
      }
    } catch (e) {
      print(e);
      return 'unknown-error';
    }
  }
}
