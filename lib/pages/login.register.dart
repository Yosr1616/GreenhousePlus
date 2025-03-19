import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../auth.dart'; // Assurez-vous que cette importation est correcte
import '../reset_password_page.dart'; // Importez la page de réinitialisation du mot de passe
import '../widget_tree.dart'; // Importez la page WidgetTree
import 'home_page.dart'; // Importez la page d'accueil

class LoginPage extends StatefulWidget {
  final bool
      showRegister; // Nouveau paramètre pour afficher le formulaire d'inscription

  const LoginPage({Key? key, this.showRegister = false}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? errorMessage = '';
  bool isLogin;
  bool isEmailVerificationSent =
      false; // Suivi de l'envoi de l'e-mail de vérification
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final TextEditingController _controllerConfirmPassword =
      TextEditingController();
  bool _obscurePassword = true; // Basculer la visibilité du mot de passe
  bool _obscureConfirmPassword =
      true; // Basculer la visibilité de la confirmation du mot de passe

  _LoginPageState() : isLogin = true;

  @override
  void initState() {
    super.initState();
    isLogin = !widget.showRegister; // Utilisez le paramètre showRegister
  }

  bool _isValidEmail(String email) {
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  Future<void> signInWithEmailAndPassword() async {
    final email = _controllerEmail.text.trim();
    final password = _controllerPassword.text.trim();

    // Valider le format de l'e-mail
    if (!_isValidEmail(email)) {
      setState(() {
        errorMessage = "Veuillez entrer une adresse e-mail valide.";
      });
      return;
    }

    try {
      await Auth().signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Vérifier si l'e-mail est vérifié
      if (Auth().isEmailVerified) {
        // E-mail vérifié, naviguer vers la page d'accueil
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      } else {
        // E-mail non vérifié, naviguer vers l'écran de vérification d'e-mail
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const VerifyEmailScreen()),
        );
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message; // Message d'erreur de Firebase
      });
    } on Exception catch (e) {
      setState(() {
        errorMessage =
            e.toString(); // Afficher le message d'erreur personnalisé
      });
    }
  }

  Future<void> createUserWithEmailAndPassword() async {
    // Valider la force du mot de passe
    if (!_isPasswordStrong(_controllerPassword.text)) {
      setState(() {
        errorMessage =
            'Le mot de passe doit contenir au moins 8 caractères, dont des majuscules, des minuscules, des chiffres et des caractères spéciaux.';
      });
      return;
    }

    // Valider la correspondance des mots de passe
    if (_controllerPassword.text != _controllerConfirmPassword.text) {
      setState(() {
        errorMessage = 'Les mots de passe ne correspondent pas.';
      });
      return;
    }

    try {
      await Auth().createUserWithEmailAndPassword(
        email: _controllerEmail.text,
        password: _controllerPassword.text,
      );
      setState(() {
        isEmailVerificationSent = true; // Afficher le message de vérification
        errorMessage = null;
      });

      // Naviguer vers l'écran de vérification d'e-mail après une inscription réussie
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const VerifyEmailScreen()),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
      });
    }
  }

  // Fonction pour vérifier la force du mot de passe
  bool _isPasswordStrong(String password) {
    // Au moins 8 caractères, une majuscule, une minuscule, un chiffre et un caractère spécial
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[\W_]).{8,}$',
    );
    return passwordRegex.hasMatch(password);
  }

  Widget _title() {
    return Text(
      isLogin
          ? "Content de vous revoir !"
          : "Inscrivez-vous !", // Titre dynamique basé sur isLogin
      style: const TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.bold,
        color: Color(0xFF79C141),
      ),
    );
  }

  Widget _entryField(String title, TextEditingController controller,
      {bool obscureText = false, VoidCallback? onToggleVisibility}) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 190, 204, 202),
        hintText: title,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        suffixIcon: onToggleVisibility != null
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
      ),
    );
  }

  Widget _errorMessage() {
    return Text(
      errorMessage == '' ? '' : 'Humm? $errorMessage',
      style: TextStyle(color: Colors.red),
    );
  }

  Widget _submitButton() {
    return ElevatedButton(
      onPressed:
          isLogin ? signInWithEmailAndPassword : createUserWithEmailAndPassword,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF79C141),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Text(
        isLogin ? 'Connexion' : 'Inscription',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }

  Widget _loginOrRegisterButton() {
    return TextButton(
      onPressed: () {
        setState(() {
          isLogin = !isLogin;
        });
      },
      child: Text(
        isLogin ? 'Inscription' : 'Connexion',
        style: TextStyle(
          color: Colors.teal,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3EADC),
      body: SafeArea(
        child: Stack(
          children: [
            // Contenu principal
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                        height: 100), // Espace pour l'icône de retour
                    _title(),
                    const SizedBox(height: 20),
                    Image.asset(
                      'assets/img2.png', // Chemin de votre image dans le dossier assets
                      width: 150,
                      height: 150,
                    ),
                    const SizedBox(height: 20),
                    _entryField('E-mail', _controllerEmail),
                    const SizedBox(height: 15),
                    _entryField(
                      'Mot de passe',
                      _controllerPassword,
                      obscureText: _obscurePassword,
                      onToggleVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    if (!isLogin) const SizedBox(height: 15),
                    if (!isLogin)
                      _entryField(
                        'Confirmer le mot de passe',
                        _controllerConfirmPassword,
                        obscureText: _obscureConfirmPassword,
                        onToggleVisibility: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    const SizedBox(height: 10),
                    // Afficher "Mot de passe oublié ?" uniquement sur la page de connexion
                    if (isLogin)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ResetPasswordPage()),
                            );
                          },
                          child: const Text(
                            "Mot de passe oublié ?",
                            style: TextStyle(
                              color: Colors.teal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    if (isEmailVerificationSent)
                      Column(
                        children: [
                          const Text(
                            "Un e-mail de vérification a été envoyé. Veuillez vérifier votre boîte de réception.",
                            style: TextStyle(color: Colors.green),
                          ),
                          TextButton(
                            onPressed: () async {
                              try {
                                await Auth().sendEmailVerification();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text("E-mail de vérification renvoyé."),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              } catch (e) {
                                setState(() {
                                  errorMessage = e.toString();
                                });
                              }
                            },
                            child: const Text(
                              "Renvoyer l'e-mail de vérification",
                              style: TextStyle(color: Colors.teal),
                            ),
                          ),
                        ],
                      ),
                    if (errorMessage != null)
                      Column(
                        children: [
                          Text(
                            errorMessage!,
                            style: TextStyle(color: Colors.red),
                          ),
                          if (errorMessage!.contains("vérifier votre e-mail"))
                            TextButton(
                              onPressed: () async {
                                try {
                                  await Auth().sendEmailVerification();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "E-mail de vérification renvoyé."),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                } catch (e) {
                                  setState(() {
                                    errorMessage = e.toString();
                                  });
                                }
                              },
                              child: const Text(
                                "Renvoyer l'e-mail de vérification",
                                style: TextStyle(color: Colors.teal),
                              ),
                            ),
                        ],
                      ),
                    _submitButton(),
                    const SizedBox(height: 10), // Ajouter un espace
                    _loginOrRegisterButton(), // Toujours afficher "Inscription" ou "Connexion"
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
