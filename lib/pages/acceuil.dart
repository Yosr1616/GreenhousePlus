import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'PlantProvider.dart';

class AcceuilPage extends StatelessWidget {
  const AcceuilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      padding: const EdgeInsets.all(8),
      children: const [
        CategoryCard(
          title: 'Température',
          icon: Icons.thermostat,
          value: '25°C',
        ),
        CategoryCard(
          title: 'Humidité',
          icon: Icons.water_drop,
          value: '60%',
        ),
        CategoryCard(
          title: 'Humidité Sol',
          icon: Icons.grass,
          value: '45%',
        ),
        CategoryCard(
          title: 'Sécurité',
          icon: Icons.local_fire_department,
          value: 'Sécurisé',
        ),
      ],
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;

  const CategoryCard({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 254, 254, 254),
            Color.fromARGB(255, 205, 218, 192),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: const Color(0xFF79C141)),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF79C141),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
