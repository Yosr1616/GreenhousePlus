import 'package:flutter/material.dart';

class NotificationPreferencesPage extends StatelessWidget {
  const NotificationPreferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFE3EADC), // Solid background
          child: Stack(
            children: [
              // Main Content
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // Custom AppBar with Back Button and Title
                    Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Notification Preferences',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Form-like Layout with Notifications Settings
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            // Switch List for Notifications
                            SwitchListTile(
                              title: const Text('Enable Push Notifications',
                                  style: TextStyle(color: Color(0xFF79C141))),
                              value: true,
                              onChanged: (bool value) {
                                // Handle push notification toggle
                              },
                              tileColor:
                                  const Color.fromRGBO(44, 131, 33, 0.082),
                              activeColor: const Color(0xFF79C141),
                            ),
                            SwitchListTile(
                              title: const Text('Enable SMS Alerts',
                                  style: TextStyle(color: Color(0xFF79C141))),
                              value: false,
                              onChanged: (bool value) {
                                // Handle SMS alert toggle
                              },
                              tileColor:
                                  const Color.fromRGBO(44, 131, 33, 0.082),
                              activeColor: const Color(0xFF79C141),
                            ),
                            const SizedBox(height: 24),
                            // Save Preferences Button with Gradient Background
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
                                  // Save notification preferences
                                  Navigator.pop(
                                      context); // Go back to settings page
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
                                  'Save Preferences',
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
