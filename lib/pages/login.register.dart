import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../auth.dart';
import '../reset_password_page.dart';
import '../widget_tree.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  final bool showRegister;

  const LoginPage({Key? key, this.showRegister = false}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLogin = true;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void initState() {
    super.initState();
    _isLogin = !widget.showRegister;
  }

  bool _isStrongPassword(String password) {
    // Check if password is at least 8 characters long
    if (password.length < 8) return false;

    // Check if password contains at least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) return false;

    // Check if password contains at least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) return false;

    // Check if password contains at least one digit
    if (!password.contains(RegExp(r'[0-9]'))) return false;

    // Check if password contains at least one special character
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;

    return true;
  }

  Future<void> _submit() async {
    try {
      if (_isLogin) {
        // Login
        await Auth().signInWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
      } else {
        // Registration
        if (_passwordController.text != _confirmPasswordController.text) {
          throw "Les mots de passe ne correspondent pas";
        }
        if (!_isStrongPassword(_passwordController.text)) {
          throw "Le mot de passe doit contenir au moins 8 caractères, une majuscule, une minuscule, un chiffre et un caractère spécial.";
        }
        await Auth().createUserWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const VerifyEmailScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3EADC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_isLogin ? "Content de vous revoir !" : "Inscrivez-vous !",
                  style:
                      const TextStyle(fontSize: 34, color: Color(0xFF79C141))),
              const SizedBox(height: 20),
              Image.asset('assets/img2.png', width: 150, height: 150),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFBECCCA),
                  hintText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _passwordController,
                obscureText: !_showPassword,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFBECCCA),
                  hintText: 'Mot de passe',
                  suffixIcon: IconButton(
                    icon: Icon(_showPassword
                        ? Icons.visibility
                        : Icons.visibility_off),
                    onPressed: () =>
                        setState(() => _showPassword = !_showPassword),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              if (!_isLogin) ...[
                const SizedBox(height: 15),
                TextField(
                  controller: _confirmPasswordController,
                  obscureText: !_showConfirmPassword,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFBECCCA),
                    hintText: 'Confirmez le mot de passe',
                    suffixIcon: IconButton(
                      icon: Icon(_showConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () => setState(
                          () => _showConfirmPassword = !_showConfirmPassword),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF79C141),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(_isLogin ? 'Connexion' : 'Inscription',
                    style: const TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () => setState(() => _isLogin = !_isLogin),
                child: Text(
                    _isLogin
                        ? 'Créer un compte'
                        : 'Déjà un compte ? Se connecter',
                    style: const TextStyle(color: Colors.teal)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
