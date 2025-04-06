import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'PlantProvider.dart';

class StatistiquePage extends StatelessWidget {
  const StatistiquePage({super.key});

  @override
  Widget build(BuildContext context) {
    final plantProvider = Provider.of<PlantProvider>(context, listen: true);

    return Column(
      children: [
        Center(
          child: Column(
            children: [
              SvgPicture.asset(
                'assets/undraw_dashboard_p93p.svg',
                height: 200,
                placeholderBuilder: (context) =>
                    const CircularProgressIndicator(),
              ),
              const SizedBox(height: 20),
              Text(
                'Statistiques pour ${plantProvider.selectedPlant ?? 'votre plante'}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        const Expanded(
          child: Center(
            child: Text(
              'Graphiques et statistiques détaillées\nseront affichés ici',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
