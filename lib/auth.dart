import 'package:firebase_auth/firebase_auth.dart';

class Auth {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Getters
  User? get currentUser => _firebaseAuth.currentUser;
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
  bool get isEmailVerified => _firebaseAuth.currentUser?.emailVerified ?? false;

  /// Inscription avec email et mot de passe
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user?.sendEmailVerification();
      await userCredential.user?.reload();

      return userCredential; // Retourne les credentials pour utilisation ultérieure
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// Connexion avec email et mot de passe
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user?.emailVerified != true) {
        await signOut();
        throw Exception(
            "Veuillez vérifier votre email avant de vous connecter.");
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// Déconnexion
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  /// Envoi d'email de réinitialisation
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// Envoi d'email de vérification
  Future<void> sendEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// Messages d'erreur en français
  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return "Aucun compte trouvé avec cet email. Veuillez vous inscrire.";
      case 'wrong-password':
        return "Mot de passe incorrect. Veuillez réessayer.";
      case 'email-already-in-use':
        return "Cet email est déjà utilisé. Veuillez vous connecter.";
      case 'weak-password':
        return "Le mot de passe est trop faible. Veuillez en choisir un plus fort.";
      case 'invalid-email':
        return "L'adresse email est invalide.";
      case 'user-disabled':
        return "Ce compte a été désactivé.";
      case 'operation-not-allowed':
        return "Les comptes email/mot de passe ne sont pas activés.";
      case 'too-many-requests':
        return "Trop de tentatives. Veuillez réessayer plus tard.";
      default:
        return "Une erreur s'est produite. Veuillez réessayer.";
    }
  }
}
