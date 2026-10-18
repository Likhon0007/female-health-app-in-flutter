// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Instantiate GoogleSignIn directly
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final String cleanEmail = email.trim();
      if (cleanEmail.isEmpty) throw Exception('Please enter your email address.');
      if (password.isEmpty) throw Exception('Please enter your password.');
      if (password.length < 6) throw Exception('Password must be at least 6 characters long.');

      return await _auth.createUserWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      final String cleanEmail = email.trim();
      if (cleanEmail.isEmpty) throw Exception('Please enter your email address.');
      if (password.isEmpty) throw Exception('Please enter your password.');

      return await _auth.signInWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<UserCredential> googleLogin() async {
    try {
      if (kIsWeb) {
        final GoogleAuthProvider googleProvider = GoogleAuthProvider();
        googleProvider.setCustomParameters({'prompt': 'select_account'});
        return await _auth.signInWithPopup(googleProvider);
      }

      await _googleSignIn.initialize();
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();

      if (googleUser == null) {
        throw Exception('Google sign-in was cancelled.');
      }

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final String? idToken = googleAuth.idToken;

      if (idToken == null || idToken.isEmpty) {
        throw Exception(
          'Google did not return an ID token. '
              'Please check your Google/Firebase configuration.',
        );
      }

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      throw Exception('Google sign-in failed: $e');
    }
  }

  Future<void> logout() async {
    try {
      if (!kIsWeb) {
        try {
          await _googleSignIn.signOut();
        } catch (_) {}
      }
      await _auth.signOut();
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      final String cleanEmail = email.trim();
      if (cleanEmail.isEmpty) throw Exception('Please enter your email address.');
      await _auth.sendPasswordResetEmail(email: cleanEmail);
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      throw Exception('Password reset failed: $e');
    }
  }

  String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email': return 'Please enter a valid email address.';
      case 'user-not-found': return 'No account was found with this email.';
      case 'wrong-password': return 'Incorrect password.';
      case 'invalid-credential': return 'Email or password is incorrect.';
      case 'email-already-in-use': return 'An account already exists with this email.';
      case 'weak-password': return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed': return 'This sign-in method is not enabled in Firebase.';
      case 'popup-closed-by-user': return 'Google sign-in was cancelled.';
      case 'popup-blocked': return 'The Google sign-in popup was blocked by your browser.';
      case 'network-request-failed': return 'Network error. Please check your internet connection.';
      case 'too-many-requests': return 'Too many attempts. Please try again later.';
      case 'user-disabled': return 'This account has been disabled.';
      default: return e.message ?? 'Authentication failed.';
    }
  }
}