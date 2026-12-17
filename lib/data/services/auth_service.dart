import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../core/error/failure.dart';
import '../../core/error/result.dart';

class AuthService {
  AuthService(this._auth, this._googleSignIn);

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  /// google_sign_in 7.x requires initialize() once before any other call.
  Future<void> init() => _googleSignIn.initialize();

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<Result<User>> signInWithGoogle() async {
    debugPrint('SIGNIN: started');
    try {
      final account = await _googleSignIn.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        return const Err(AuthFailure('Google did not return a valid token.'));
      }
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final result = await _auth.signInWithCredential(credential);
      final user = result.user;
      return user == null
          ? const Err(AuthFailure())
          : Success(user);
    } on GoogleSignInException catch (e) {
      debugPrint('GOOGLE_SIGNIN code=${e.code} desc=${e.description}');
      return Err(
        e.code == GoogleSignInExceptionCode.canceled
            ? const AuthFailure('Sign-in was cancelled.')
            : const AuthFailure(),
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('FIREBASE_AUTH code=${e.code} msg=${e.message}');
      return const Err(AuthFailure());
    } catch (e, st) {
      debugPrint('SIGNIN_UNKNOWN $e\n$st');
      return const Err(AuthFailure());
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
