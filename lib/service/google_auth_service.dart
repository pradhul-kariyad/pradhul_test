import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  GoogleAuthService({this.firebaseAuth});

  final FirebaseAuth? firebaseAuth;
  bool _initialized = false;

  FirebaseAuth get _auth => firebaseAuth ?? FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Future<User?> signInWithGoogle() async {
    if (kIsWeb) {
      try {
        final result = await _auth.signInWithPopup(GoogleAuthProvider());
        return result.user;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'popup-blocked' ||
            e.code == 'operation-not-supported-in-this-environment') {
          await _auth.signInWithRedirect(GoogleAuthProvider());
          return null;
        }
        rethrow;
      }
    }

    if (!_initialized) {
      await GoogleSignIn.instance.initialize();
      _initialized = true;
    }

    final account = await GoogleSignIn.instance.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw Exception('Google authentication failed: missing ID token');
    }

    final credential = GoogleAuthProvider.credential(idToken: idToken);
    final userCredential = await _auth.signInWithCredential(credential);
    return userCredential.user;
  }

  Future<void> signOut() async {
    if (!kIsWeb && _initialized) {
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }
}
