import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

// Holds the user and does the login, sign up and log out with Firebase.
//
// login, signUp and loginWithGoogle return null when they succeed.
// When they fail they return a translation key for the error message.
class UserProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool isLoading = false;
  bool hidePassword = true;

  // The logged in user, or null if nobody is logged in.
  User? get user => _auth.currentUser;

  void togglePassword() {
    hidePassword = !hidePassword;
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) return 'error_empty_fields';

    return _run(() async {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    });
  }

  Future<String?> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      return 'error_empty_fields';
    }
    if (password != confirmPassword) return 'error_passwords_not_match';

    return _run(() async {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await _auth.currentUser?.updateDisplayName(name);
    });
  }

  Future<String?> loginWithGoogle() async {
    return _run(() async {
      // In the browser, Firebase opens the Google window itself.
      if (kIsWeb) {
        await _auth.signInWithPopup(GoogleAuthProvider());
        return;
      }

      // On Android:
      // 1. The user picks a Google account.
      final account = await GoogleSignIn.instance.authenticate();
      // 2. We give the Google token to Firebase to log the user in.
      final credential = GoogleAuthProvider.credential(
        idToken: account.authentication.idToken,
      );
      await _auth.signInWithCredential(credential);
    });
  }

  Future<void> logOut() async {
    await _auth.signOut();
    // Also forget the Google account, so the user can pick another one.
    if (!kIsWeb) await GoogleSignIn.instance.signOut();
    notifyListeners();
  }

  // Shows the loading, runs the action, and catches the errors.
  // It is here so we don't repeat the same try / catch three times.
  Future<String?> _run(Future<void> Function() action) async {
    isLoading = true;
    notifyListeners();

    try {
      await action();
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase error: ${e.code}');
      return _errorKey(e.code);
    } on GoogleSignInException catch (e) {
      debugPrint('Google error: ${e.code} ${e.description}');
      return 'error_google';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Changes the Firebase error code to a translation key.
  String _errorKey(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'error_wrong_login';
      case 'email-already-in-use':
        return 'error_email_used';
      case 'weak-password':
        return 'error_weak_password';
      case 'invalid-email':
        return 'error_invalid_email';
      case 'popup-closed-by-user':
      case 'cancelled-popup-request':
        return 'error_google';
      case 'network-request-failed':
        return 'error_no_internet';
      default:
        return 'error_general';
    }
  }
}
