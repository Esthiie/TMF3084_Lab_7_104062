import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Future<void> register({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapAuthCode(e.code, e.message);
    } on FirebaseException catch (e) {
      throw _mapAuthCode(e.code, e.message);
    } catch (e) {
      throw 'Registration error: $e';
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapAuthCode(e.code, e.message);
    } on FirebaseException catch (e) {
      throw _mapAuthCode(e.code, e.message);
    } catch (e) {
      throw 'Login error: $e';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _mapAuthCode(String code, String? message) {
    switch (code) {
      case 'operation-not-allowed':
        return 'Email/Password sign-in is disabled in Firebase Console.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      default:
        return (message != null && message.isNotEmpty)
            ? '$code: $message'
            : 'Auth error ($code). Check Firebase Console settings.';
    }
  }
}
