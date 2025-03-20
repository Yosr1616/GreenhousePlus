import 'package:firebase_auth/firebase_auth.dart';

class Auth {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// ✅ **Connexion avec email et mot de passe (bloquer si l'email n'est pas vérifié)**
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user
          ?.reload(); // Actualiser les données de l'utilisateur

      if (userCredential.user?.emailVerified == false) {
        await userCredential.user
            ?.sendEmailVerification(); // Renvoyer l'email de vérification
        throw Exception(
            "Veuillez vérifier votre email avant de vous connecter. Un nouvel email de vérification a été envoyé.");
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Inscription avec email et mot de passe (empêcher l'utilisation tant que l'email n'est pas vérifié)**
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Envoyer l'email de vérification
      await userCredential.user?.sendEmailVerification();
      await userCredential.user
          ?.reload(); // Actualiser les données de l'utilisateur

      throw Exception(
          "Compte créé ! Veuillez vérifier votre email avant de vous connecter.");
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Déconnexion**
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  /// ✅ **Envoyer un email de réinitialisation du mot de passe**
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e.code));
    }
  }

  /// ✅ **Envoyer un email de vérification**
  Future<void> sendEmailVerification() async {
    final user = _firebaseAuth.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    } else {
      throw Exception(
          "L'utilisateur n'est pas connecté ou l'email est déjà vérifié.");
    }
  }

  /// ✅ **Vérifier si l'email est vérifié**
  bool get isEmailVerified => _firebaseAuth.currentUser?.emailVerified ?? false;

  /// 🔹 **Fonction utilitaire pour gérer les messages d'erreur de Firebase**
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
      default:
        return "Une erreur s'est produite. Veuillez réessayer.";
    }
  }
}
