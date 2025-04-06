import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore
import 'PlantProvider.dart';
import 'home_page.dart';
import 'plant_item.dart';
import 'login.register.dart';

class PlantHome extends StatefulWidget {
  final bool isFromSettings;

  const PlantHome({Key? key, this.isFromSettings = false}) : super(key: key);

  @override
  _PlantHomeState createState() => _PlantHomeState();
}

class _PlantHomeState extends State<PlantHome>
    with SingleTickerProviderStateMixin {
  int? selectedIndex;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  final List<String> plantNames = [
    'Basilic',
    'Menthe',
    'Lavande',
  ];

  final List<String> plantImageAssets = [
    'assets/basilic.jpg',
    'assets/menthe.jpg',
    'assets/lavande.jpg',
  ];

  TextEditingController _searchController = TextEditingController();
  List<String> filteredPlantNames = [];
  bool showError = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 700),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
    filteredPlantNames = List.from(plantNames);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _filterPlants(String query) {
    setState(() {
      filteredPlantNames = plantNames
          .where((plant) => plant.toLowerCase().contains(query.toLowerCase()))
          .toList();
      showError = filteredPlantNames.isEmpty;
    });
  }

  Future<void> _savePlantType(String plantType) async {
    try {
      // Get the serreId from PlantProvider
      final plantProvider = Provider.of<PlantProvider>(context, listen: false);
      final serreId = plantProvider.serreId;

      if (serreId == null || serreId.isEmpty) {
        throw "ID de serre non trouvé.";
      }

      // Retrieve the `serres` document to check for an existing `plantId`
      final serreDoc = await FirebaseFirestore.instance
          .collection('serres')
          .doc(serreId)
          .get();

      final String? plantId = serreDoc['plantId'];

      if (plantId != null && plantId.isNotEmpty) {
        // Update the existing plant document in the `plants` collection
        await FirebaseFirestore.instance
            .collection('plants')
            .doc(plantId)
            .update({
          'type': plantType, // Update the plant type
        });
      } else {
        // Generate a new plantId and create a new document in the `plants` collection
        final newPlantId =
            FirebaseFirestore.instance.collection('plants').doc().id;

        await FirebaseFirestore.instance
            .collection('plants')
            .doc(newPlantId)
            .set({
          'id': newPlantId,
          'type': plantType, // Selected plant type
          'humidity': null, // Initial value
          'temperature': null, // Initial value
        });

        // Update the `serres` document with the new plantId
        await FirebaseFirestore.instance
            .collection('serres')
            .doc(serreId)
            .update({
          'plantId': newPlantId,
        });
      }

      // Notify the provider of the selected plant
      plantProvider.setSelectedPlant(plantType);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Erreur lors de la sauvegarde: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final plantProvider = Provider.of<PlantProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF79C141),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    widget.isFromSettings
                        ? 'Sélectionnez Votre Plante'
                        : 'Choisissez votre plante',
                    style: TextStyle(
                      color: const Color(0xFFE3EADC),
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Times New Roman',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Plantes tendances pour votre intérieur',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Times New Roman',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3EADC),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Rechercher',
                        border: InputBorder.none,
                        prefixIcon:
                            Icon(Icons.search, color: const Color(0xFF79C141)),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                      onChanged: _filterPlants,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3EADC),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: showError
                      ? Center(
                          child: Text(
                            'Aucune plante trouvée',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: filteredPlantNames.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () async {
                                final selectedPlant = filteredPlantNames[index];
                                try {
                                  // Save the selected plant type in Firestore
                                  await _savePlantType(selectedPlant);

                                  // Navigate to the next screen
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => HomePage()),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Erreur lors de la mise à jour: ${e.toString()}')),
                                  );
                                }
                              },
                              child: PlantItem(
                                name: filteredPlantNames[index],
                                imageUrl: plantImageAssets[plantNames
                                    .indexOf(filteredPlantNames[index])],
                                isSelected: selectedIndex ==
                                    plantNames
                                        .indexOf(filteredPlantNames[index]),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
