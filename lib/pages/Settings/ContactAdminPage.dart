// Settings/ContactAdminPage.dart
import 'package:flutter/material.dart';

class ContactAdminPage extends StatelessWidget {
  const ContactAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color:
              const Color(0xFFE3EADC), // Solid red background (matching Code 1)
          child: Stack(
            children: [
              // Main Content
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // AppBar Replacement
                    Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Contacter Admin',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 70),
                    // Glassmorphism Card for Form (matching Code 1)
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
                          child: Column(
                            children: [
                              const Text(
                                'Si vous avez besoin d\'aide, contactez l\'administrateur :',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF79C141), // Green text
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Name Field
                              _buildTextField('Votre nom', 'Entrez votre nom'),
                              const SizedBox(height: 20),
                              // Email Field
                              _buildTextField(
                                  'Email', 'Entrez votre adresse e-mail'),
                              const SizedBox(height: 20),
                              // Subject Field
                              _buildTextField(
                                  'Sujet', 'Entrez l\'objet de votre message'),
                              const SizedBox(height: 20),
                              // Message Field
                              TextField(
                                decoration: InputDecoration(
                                  labelText: 'Message',
                                  hintText:
                                      'Décrivez votre problème ou feedback...',
                                  labelStyle: const TextStyle(
                                      color: Color(0xFF79C141)), // Green text
                                  hintStyle: TextStyle(
                                    color: Color.fromRGBO(255, 255, 255, 0.7),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor: Color.fromRGBO(
                                      44, 131, 33, 0.082), // Matching Code 1
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(
                                        color: Color(0xFF79C141),
                                        width: 2), // Green border
                                  ),
                                ),
                                maxLines: 5,
                              ),
                              const SizedBox(height: 30),
                              // Send Button (matching Code 1)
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
                                    // Logic to send the form
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Votre message a été envoyé !'),
                                        backgroundColor:
                                            const Color(0xFF79C141),
                                      ),
                                    );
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
                                    'Envoyer',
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Function to Build TextFields (matching Code 1)
  Widget _buildTextField(String label, String hint) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: Color(0xFF79C141)), // Green text
        hintStyle: TextStyle(
          color: Color.fromRGBO(255, 255, 255, 0.7),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Color.fromRGBO(44, 131, 33, 0.082), // Matching Code 1
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
              color: Color(0xFF79C141), width: 2), // Green border
        ),
      ),
    );
  }
}
