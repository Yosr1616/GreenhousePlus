import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth.dart'; // Import your auth.dart file
import 'package:teste/reset_password_page.dart'; // Import the reset password page
import 'home_page.dart'; // Import your home page
import 'package:teste/widget_tree.dart'; // Import your widget tree or other necessary files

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
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _isLogin = !widget.showRegister;
    _loadSavedCredentials(); // Load saved credentials when the page initializes
  }

  // Load saved email and password from SharedPreferences
  Future<void> _loadSavedCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        _rememberMe = prefs.getBool('rememberMe') ?? false;
        if (_rememberMe) {
          _emailController.text = prefs.getString('savedEmail') ?? '';
          _passwordController.text = prefs.getString('savedPassword') ?? '';
        }
      });
      print('Loaded saved credentials: $_rememberMe, ${_emailController.text}');
    } catch (e) {
      print('Error loading saved credentials: $e');
    }
  }

  // Save email and password to SharedPreferences
  Future<void> _saveCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_rememberMe) {
        await prefs.setString('savedEmail', _emailController.text);
        await prefs.setString('savedPassword', _passwordController.text);
        await prefs.setBool('rememberMe', true);
        print('Credentials saved: ${_emailController.text}');
      } else {
        await prefs.remove('savedEmail');
        await prefs.remove('savedPassword');
        await prefs.setBool('rememberMe', false);
        print('Credentials cleared');
      }
    } catch (e) {
      print('Error saving credentials: $e');
    }
  }

  // Check if the password is strong
  bool _isStrongPassword(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[A-Z]'))) return false;
    if (!password.contains(RegExp(r'[a-z]'))) return false;
    if (!password.contains(RegExp(r'[0-9]'))) return false;
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;
    return true;
  }

  // Handle login or signup
  Future<void> _submit() async {
    try {
      if (_isLogin) {
        await Auth().signInWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
        await _saveCredentials(); // Save credentials after successful login
      } else {
        if (_passwordController.text != _confirmPasswordController.text) {
          throw "Les mots de passe ne correspondent pas.";
        }
        if (!_isStrongPassword(_passwordController.text)) {
          throw "Le mot de passe doit contenir au moins 8 caractères, dont une majuscule, une minuscule, un chiffre et un caractère spécial.";
        }
        await Auth().createUserWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
        await _saveCredentials(); // Save credentials after successful signup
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
    final TextStyle mainTextStyle = TextStyle(
      fontFamily: 'Times New Roman',
      fontWeight: FontWeight.bold,
      fontSize: 34,
      color: const Color(0xFF79C141),
    );

    final TextStyle secondaryTextStyle = TextStyle(
      fontFamily: 'Times New Roman',
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: Colors.teal,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFE3EADC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isLogin ? "Bienvenue !" : "Rejoignez-nous !",
                style: mainTextStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Image.asset('assets/img2.png', width: 150, height: 150),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFBECCCA),
                  hintText: 'Votre adresse email',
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
                  hintText: 'Votre mot de passe',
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
                    hintText: 'Confirmez votre mot de passe',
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
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _rememberMe,
                    onChanged: (value) {
                      setState(() {
                        _rememberMe = value ?? false;
                        print('Remember Me checkbox toggled: $_rememberMe');
                      });
                    },
                  ),
                  Text(
                    'Se souvenir de moi',
                    style: secondaryTextStyle,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF79C141),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  _isLogin ? 'Se connecter' : 'Créer un compte',
                  style: TextStyle(
                    fontFamily: 'Times New Roman',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // "Mot de passe oublié" button
              if (_isLogin) ...[
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResetPasswordPage(),
                      ),
                    );
                  },
                  child: Text(
                    'Mot de passe oublié ?',
                    style: TextStyle(
                      fontFamily: 'Times New Roman',
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              TextButton(
                onPressed: () => setState(() => _isLogin = !_isLogin),
                child: Text(
                  _isLogin
                      ? 'Pas encore de compte ? Inscrivez-vous'
                      : 'Déjà un compte ? Connectez-vous',
                  style: secondaryTextStyle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
