import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileEditPage extends StatefulWidget {
  const ProfileEditPage({super.key});

  @override
  _ProfileEditPageState createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends State<ProfileEditPage> {
  final _formKey = GlobalKey<FormState>();
  File? _image;
  final _picker = ImagePicker();

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library,
                  color: Color.fromARGB(255, 50, 179, 46)),
              title: const Text('Choisir depuis la galerie',
                  style: TextStyle(color: Color.fromARGB(255, 50, 179, 46))),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile =
                    await _picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) {
                  setState(() {
                    _image = File(pickedFile.path);
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt,
                  color: Color.fromARGB(255, 50, 179, 46)),
              title: const Text('Prendre une photo',
                  style: TextStyle(color: Color.fromARGB(255, 50, 179, 46))),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile =
                    await _picker.pickImage(source: ImageSource.camera);
                if (pickedFile != null) {
                  setState(() {
                    _image = File(pickedFile.path);
                  });
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFE3EADC), // Fond vert uni
          child: Stack(
            children: [
              // Contenu principal
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // Remplacement de l'AppBar
                    Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Modifier le Profil',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Carte avec dégradé vert
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 254, 254, 254),
                                Color.fromARGB(255, 205, 218, 192)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Color.fromRGBO(7, 152, 39, 0.282),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 24, 143, 9)
                                    .withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: _pickImage,
                                  child: CircleAvatar(
                                    radius: 60,
                                    backgroundColor: const Color(0xFF79C141),
                                    backgroundImage: _image != null
                                        ? FileImage(_image!)
                                        : null,
                                    child: _image == null
                                        ? const Icon(Icons.camera_alt,
                                            size: 40, color: Colors.white)
                                        : null,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  'Najar Yosr',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF79C141),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                // Champ Nom
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Nom',
                                    labelStyle: const TextStyle(
                                        color: const Color(0xFF79C141)),
                                    hintStyle: TextStyle(
                                      color: Color.fromRGBO(255, 255, 255, 0.7),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor:
                                        Color.fromRGBO(44, 131, 33, 0.082),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                          color: const Color(0xFF79C141),
                                          width: 2),
                                    ),
                                    prefixIcon: const Icon(Icons.person,
                                        color: const Color(0xFF79C141)),
                                  ),
                                  validator: (value) => value!.isEmpty
                                      ? 'Entrez votre nom'
                                      : null,
                                ),
                                const SizedBox(height: 16),
                                // Champ Email
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    labelStyle: const TextStyle(
                                        color: const Color(0xFF79C141)),
                                    hintStyle: TextStyle(
                                      color: Color.fromRGBO(255, 255, 255, 0.7),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor:
                                        Color.fromRGBO(44, 131, 33, 0.082),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                          color: const Color(0xFF79C141),
                                          width: 2),
                                    ),
                                    prefixIcon: const Icon(Icons.email,
                                        color: const Color(0xFF79C141)),
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) => value!.contains('@')
                                      ? null
                                      : 'Entrez un email valide',
                                ),
                                const SizedBox(height: 16),
                                // Champ Mot de passe
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Mot de passe',
                                    labelStyle: const TextStyle(
                                        color: const Color(0xFF79C141)),
                                    hintStyle: TextStyle(
                                      color: Color.fromRGBO(255, 255, 255, 0.7),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor:
                                        Color.fromRGBO(44, 131, 33, 0.082),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                          color: const Color(0xFF79C141),
                                          width: 2),
                                    ),
                                    prefixIcon: const Icon(Icons.lock,
                                        color: const Color(0xFF79C141)),
                                  ),
                                  obscureText: true,
                                  validator: (value) => value!.length >= 6
                                      ? null
                                      : 'Le mot de passe doit contenir au moins 6 caractères',
                                ),
                                const SizedBox(height: 24),
                                // Bouton Enregistrer les modifications
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color.fromARGB(255, 194, 220, 175),
                                        Color(0xFF79C141),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        // Enregistrer les modifications du profil
                                        Navigator.pop(context);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Enregistrer les modifications',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
