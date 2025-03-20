import 'package:flutter/material.dart';

class NotificationPreferencesPage extends StatelessWidget {
  const NotificationPreferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFE3EADC), // Fond uni
          child: Stack(
            children: [
              // Contenu principal
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // Barre d'application personnalisée avec bouton de retour et titre
                    Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Préférences de Notifications',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Disposition de type formulaire pour les paramètres de notifications
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            // Interrupteurs pour les notifications
                            SwitchListTile(
                              title: const Text(
                                  'Activer les Notifications Push',
                                  style: TextStyle(color: Color(0xFF79C141))),
                              value: true,
                              onChanged: (bool value) {
                                // Gérer l'activation/désactivation des notifications push
                              },
                              tileColor:
                                  const Color.fromRGBO(44, 131, 33, 0.082),
                              activeColor: const Color(0xFF79C141),
                            ),
                            SwitchListTile(
                              title: const Text('Activer les Alertes SMS',
                                  style: TextStyle(color: Color(0xFF79C141))),
                              value: false,
                              onChanged: (bool value) {
                                // Gérer l'activation/désactivation des alertes SMS
                              },
                              tileColor:
                                  const Color.fromRGBO(44, 131, 33, 0.082),
                              activeColor: const Color(0xFF79C141),
                            ),
                            const SizedBox(height: 24),
                            // Bouton Enregistrer les Préférences avec fond dégradé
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
                                  // Enregistrer les préférences de notifications
                                  Navigator.pop(
                                      context); // Retourner à la page des paramètres
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Enregistrer les Préférences',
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
