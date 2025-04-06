import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile_scanner/mobile_scanner.dart'; // Import mobile_scanner
import '../auth.dart'; // Import your auth.dart file
import 'package:teste/reset_password_page.dart'; // Import the reset password page
import 'package:teste/widget_tree.dart'; // Import your widget tree or other necessary files
import 'package:provider/provider.dart';
import 'PlantProvider.dart';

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
  String? _scannedSerreId;
  String? _serreName;

  @override
  void initState() {
    super.initState();
    _isLogin = !widget.showRegister;
    _loadSavedCredentials();
  }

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
    } catch (e) {
      print('Error loading saved credentials: $e');
    }
  }

  Future<void> _saveCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_rememberMe) {
        await prefs.setString('savedEmail', _emailController.text);
        await prefs.setString('savedPassword', _passwordController.text);
        await prefs.setBool('rememberMe', true);
      } else {
        await prefs.remove('savedEmail');
        await prefs.remove('savedPassword');
        await prefs.setBool('rememberMe', false);
      }
    } catch (e) {
      print('Error saving credentials: $e');
    }
  }

  bool _isStrongPassword(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[A-Z]'))) return false;
    if (!password.contains(RegExp(r'[a-z]'))) return false;
    if (!password.contains(RegExp(r'[0-9]'))) return false;
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;
    return true;
  }

  Future<void> _submit() async {
    try {
      if (_isLogin) {
        await Auth().signInWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
        await _saveCredentials();
      } else {
        if (_passwordController.text != _confirmPasswordController.text) {
          throw "Les mots de passe ne correspondent pas.";
        }
        if (!_isStrongPassword(_passwordController.text)) {
          throw "Le mot de passe doit contenir au moins 8 caractères, dont une majuscule, une minuscule, un chiffre et un caractère spécial.";
        }
        final userCredential = await Auth().createUserWithEmailAndPassword(
            email: _emailController.text, password: _passwordController.text);
        await _saveCredentials();
        // Link greenhouse if scanned
        if (_scannedSerreId != null) {
          final docRef = FirebaseFirestore.instance
              .collection('serres')
              .doc(_scannedSerreId);
          final docSnapshot = await docRef.get();

          if (!docSnapshot.exists) {
            // Create the document with default or empty fields
            await docRef.set({
              'ownerId': '', // Placeholder for ownerId
              'linkedAt': null, // Placeholder for linkedAt
              'ownerEmail': '',
              'plantId': ''
              // Placeholder for ownerEmail
            });
          }

          // Update the document with the user's details
          await docRef.update({
            'ownerId': userCredential.user!.uid,
            'linkedAt': FieldValue.serverTimestamp(),
            'ownerEmail': _emailController.text,
          });
        }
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
                const SizedBox(height: 15),
                // QR Code Scanner Button
                // Replace the current OutlinedButton with this:
                OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => QRScannerDialog(
                        onScanComplete: (scannedText) {
                          if (scannedText.startsWith('GHPLUS:')) {
                            final serreId =
                                scannedText.replaceFirst('GHPLUS:', '');
                            FirebaseFirestore.instance
                                .collection('serres')
                                .doc(serreId)
                                .get()
                                .then((doc) {
                              if (doc.exists) {
                                setState(() {
                                  _scannedSerreId = serreId;
                                  _serreName = doc['name'];
                                });
                                Provider.of<PlantProvider>(context,
                                        listen: false)
                                    .setSerreId(serreId);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('ID de serre invalide')),
                                );
                              }
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('QR code non reconnu')),
                            );
                          }
                        },
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFBECCCA),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    side: BorderSide.none,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.qr_code_scanner, color: Colors.teal),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'Scanner le QR Code.',
                            style: secondaryTextStyle,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Display scanned greenhouse info
                if (_scannedSerreId != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFBECCCA),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _serreName ?? 'Serre $_scannedSerreId',
                            style: secondaryTextStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _rememberMe,
                    onChanged: (value) {
                      setState(() {
                        _rememberMe = value ?? false;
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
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
                  _isLogin ? 'Inscrivez-vous!' : 'Connectez-vous!',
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

// QR Scanner Dialog Widget
class QRScannerDialog extends StatefulWidget {
  final Function(String scannedText) onScanComplete;

  const QRScannerDialog({Key? key, required this.onScanComplete})
      : super(key: key);

  @override
  _QRScannerDialogState createState() => _QRScannerDialogState();
}

class _QRScannerDialogState extends State<QRScannerDialog> {
  final MobileScannerController _scannerController = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Scanner le QR Code'),
      content: SizedBox(
        width: double.maxFinite,
        height: 300,
        child: Stack(
          children: [
            MobileScanner(
              controller: _scannerController,
              onDetect: (capture) {
                final List<Barcode> barcodes = capture.barcodes;
                for (final barcode in barcodes) {
                  widget.onScanComplete(barcode.rawValue ?? '');
                  Navigator.pop(context); // Close the dialog after scanning
                }
              },
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.flash_off),
                    onPressed: () {
                      _scannerController.toggleTorch();
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.switch_camera),
                    onPressed: () {
                      _scannerController.switchCamera();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }
}
