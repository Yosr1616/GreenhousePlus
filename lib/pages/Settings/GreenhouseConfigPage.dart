import 'package:flutter/material.dart';

class GreenhouseConfigPage extends StatelessWidget {
  const GreenhouseConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Greenhouse Configuration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Greenhouse Name'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Plant Type'),
              items: ['Tomato', 'Basil', 'Lettuce', 'Strawberry']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                // Handle plant type selection
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Save greenhouse configuration
                Navigator.pop(context); // Go back to settings page
              },
              child: const Text('Save Configuration'),
            ),
          ],
        ),
      ),
    );
  }
}
