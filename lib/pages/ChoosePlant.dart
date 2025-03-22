import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'PlantProvider.dart';
import 'home_page.dart';
import 'plant_item.dart';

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
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plantProvider = Provider.of<PlantProvider>(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 88, 199, 95),
      body: SafeArea(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center, // Centrer les éléments horizontalement
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Centrer les textes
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
                    textAlign: TextAlign.center, // Centrer le texte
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
                    textAlign: TextAlign.center, // Centrer le texte
                  ),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3EADC),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Rechercher',
                        border: InputBorder.none,
                        prefixIcon:
                            Icon(Icons.search, color: Colors.green[900]),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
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
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: plantNames.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                          plantProvider.setSelectedPlant(plantNames[index]);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                        },
                        child: PlantItem(
                          name: plantNames[index],
                          imageUrl: plantImageAssets[index],
                          isSelected: selectedIndex == index,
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
