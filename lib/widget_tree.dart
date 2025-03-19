import 'package:flutter/material.dart';
import 'package:teste/auth.dart'; // Import your Auth class
import 'package:teste/pages/home_page.dart'; // Import your HomePage
import 'package:teste/pages/login.register.dart';
import 'dart:async'; // Pour utiliser Timer// Import your sign-in page

class WidgetTree extends StatefulWidget {
  const WidgetTree({Key? key}) : super(key: key);

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Auth().authStateChanges, // Listen to authentication state changes
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Show loading indicator while checking authentication state
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData) {
          // User is logged in, check if email is verified
          final user = Auth().currentUser;
          if (user != null && user.emailVerified) {
            return HomePage(); // Email is verified, show HomePage
          } else {
            return const VerifyEmailScreen(); // Email is not verified, show verification screen
          }
        } else {
          return const LoginPage(); // User is not logged in, show LoginPage
        }
      },
    );
  }
}

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({Key? key}) : super(key: key);

  @override
  _VerifyEmailScreenState createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final Auth _auth = Auth(); // Utilisez votre classe Auth
  bool _isEmailVerified = false;
  bool _isLoading = true; // Indicateur de chargement
  Timer? _timer; // Timer pour la vérification périodique

  @override
  void initState() {
    super.initState();
    _startEmailVerificationCheck(); // Démarrer la vérification de l'e-mail
  }

  @override
  void dispose() {
    _timer?.cancel(); // Annuler le timer lorsque l'écran est supprimé
    super.dispose();
  }

  Future<void> _checkEmailVerification() async {
    // Recharger l'utilisateur pour obtenir l'état de vérification actuel
    await _auth.currentUser?.reload();

    // Vérifier si l'e-mail est vérifié
    setState(() {
      _isEmailVerified = _auth.isEmailVerified;
      _isLoading = false; // Arrêter l'indicateur de chargement
    });

    // Si l'e-mail est vérifié, rediriger vers la page d'accueil
    if (_isEmailVerified) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  void _startEmailVerificationCheck() {
    // Vérifier l'état de vérification de l'e-mail immédiatement
    _checkEmailVerification();

    // Vérifier l'état de vérification de l'e-mail toutes les 5 secondes
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) async {
      await _checkEmailVerification();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vérification d'e-mail"),
        backgroundColor: Color(0xFF79C141), // Couleur de l'app bar
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Illustration ou icône
            Icon(
              Icons.mark_email_read_outlined,
              size: 100,
              color: Color(0xFF79C141),
            ),
            const SizedBox(height: 20),

            // Titre
            const Text(
              "Vérifiez votre e-mail",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF79C141),
              ),
            ),
            const SizedBox(height: 10),

            // Message
            const Text(
              "Un e-mail de vérification a été envoyé à votre adresse e-mail. "
              "Veuillez vérifier votre boîte de réception et cliquer sur le lien pour activer votre compte.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Indicateur de chargement
            if (_isLoading)
              const CircularProgressIndicator(), // Afficher un indicateur de chargement
            const SizedBox(height: 20),

            // Bouton pour renvoyer l'e-mail de vérification
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  await _auth.sendEmailVerification();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("E-mail de vérification renvoyé !"),
                      backgroundColor: Colors.green,
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Erreur : ${e.toString()}"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.email_outlined),
              label: const Text("Renvoyer l'e-mail de vérification"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF79C141),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Option de déconnexion et redirection vers la page d'inscription
            TextButton(
              onPressed: () async {
                await _auth.signOut(); // Déconnexion de l'utilisateur
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPage(
                        showRegister:
                            true), // Force l'affichage du formulaire d'inscription
                  ),
                );
              },
              child: const Text(
                "Utiliser une autre adresse e-mail",
                style: TextStyle(
                  color: Color(0xFF79C141),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
