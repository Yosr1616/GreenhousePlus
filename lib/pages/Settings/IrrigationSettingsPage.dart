import 'package:flutter/material.dart';

class IrrigationSettingsPage extends StatelessWidget {
  const IrrigationSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Irrigation Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Automatic Irrigation'),
              value: true,
              onChanged: (bool value) {
                // Handle automatic irrigation toggle
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration:
                  const InputDecoration(labelText: 'Watering Frequency (days)'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Save irrigation settings
                Navigator.pop(context); // Go back to settings page
              },
              child: const Text('Save Settings'),
            ),
          ],
        ),
      ),
    );
  }
}
