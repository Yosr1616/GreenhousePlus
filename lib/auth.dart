import 'package:firebase_auth/firebase_auth.dart';

class Auth {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// ✅ **Sign in with email and password (block if email is not verified)**
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user?.reload(); // Refresh the user's data

      if (userCredential.user?.emailVerified == false) {
        await userCredential.user
            ?.sendEmailVerification(); // Resend verification email
        throw Exception(
            "Please verify your email before signing in. A new verification email has been sent.");
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Sign up with email and password (prevent usage until email is verified)**
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Send verification email
      await userCredential.user?.sendEmailVerification();
      await userCredential.user?.reload(); // Refresh the user's data

      throw Exception(
          "Account created! Please verify your email before signing in.");
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Sign out**
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  /// ✅ **Send password reset email**
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Send email verification**
  Future<void> sendEmailVerification() async {
    final user = _firebaseAuth.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    } else {
      throw Exception("User is not logged in or email is already verified.");
    }
  }

  /// ✅ **Check if email is verified**
  bool get isEmailVerified => _firebaseAuth.currentUser?.emailVerified ?? false;

  /// 🔹 **Helper function to handle Firebase error messages**
  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return "No account found with this email. Please sign up.";
      case 'wrong-password':
        return "Incorrect password. Please try again.";
      case 'email-already-in-use':
        return "This email is already in use. Please sign in.";
      case 'weak-password':
        return "The password is too weak. Please choose a stronger password.";
      case 'invalid-email':
        return "The email address is invalid.";
      default:
        return "An error occurred. Please try again.";
    }
  }
}
