import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart'; // Import Provider
import 'Settings/ProfileEditPage.dart'; // Import for ProfileEditPage
import 'Settings/NotificationPreferencesPage.dart'; // Import for NotificationPreferencesPage
import 'Settings/ContactAdminPage.dart'; // Import for ContactAdminPage
import '../auth.dart'; // Import your auth.dart file where Firebase sign-out is handled
import 'package:teste/pages/PlantProvider.dart'; // Import PlantProvider
import 'package:teste/pages/ChoosePlant.dart'; // Import PlantProvider

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  bool _irrigationOn = false;
  bool _isCardTapped = false; // State to manage card tap animation

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleIrrigation() {
    setState(() {
      _irrigationOn = !_irrigationOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    final plantProvider =
        Provider.of<PlantProvider>(context); // Access PlantProvider

    return Scaffold(
      backgroundColor: const Color(0xFFE3EADC), // Matching background
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                  text: 'G',
                  style: TextStyle(color: Colors.green, fontSize: 24)),
              TextSpan(
                  text: 'REENHOUSE',
                  style: TextStyle(color: Colors.black, fontSize: 24)),
              TextSpan(
                  text: '+',
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        elevation: 0,
        actions: const [AnimatedNotificationIcon()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  SvgPicture.asset(
                    _getSvgPath(),
                    height: _selectedIndex == 3 ? 200 : 120,
                  ),
                  const SizedBox(
                      height: 10), // Space between SVG and plant name
                  Text(
                    plantProvider.selectedPlant ??
                        'No plant selected', // Display selected plant
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(height: 0),
            Expanded(child: _getPageContent()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF79C141), // Green shade
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
              icon: Icon(Icons.touch_app), label: 'Contrôle'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: 'Statistiques'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Paramètres'),
        ],
      ),
    );
  }

  String _getSvgPath() {
    switch (_selectedIndex) {
      case 1:
        return 'assets/undraw_smart-home_9s59.svg';
      case 2:
        return 'assets/undraw_dashboard_p93p.svg';
      case 3:
        return 'assets/undraw_home-settings_lw7v.svg';
      default:
        return 'assets/undraw_build-your-home_5opd.svg';
    }
  }

  Widget _getPageContent() {
    switch (_selectedIndex) {
      case 1:
        return ControlWidget(
            title: 'Irrigation',
            isOn: _irrigationOn,
            onToggle: _toggleIrrigation);
      case 2:
        return ControlWidget(
            title: 'Irrigation',
            isOn: _irrigationOn,
            onToggle: _toggleIrrigation);
      case 3:
        return Column(
          children: [
            SizedBox(height: 20), // Espace entre l'image et les catégories
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildSettingsCard(
                    icon: Icons.person,
                    title: 'Profil Utilisateur',
                    subtitle: 'Modifiez les informations de votre profil',
                    color: const Color(0xFF79C141), // Nuance de vert
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ProfileEditPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsCard(
                    icon: Icons.notifications,
                    title: 'Préférences de Notifications',
                    subtitle: 'Personnalisez la réception des alertes',
                    color: const Color(0xFF79C141), // Nuance de vert
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                NotificationPreferencesPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsCard(
                    icon: Icons.contact_support,
                    title: 'Contacter l\'Administrateur',
                    subtitle: 'Contactez l\'administrateur',
                    color: const Color(0xFF79C141), // Nuance de vert
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ContactAdminPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  // Nouveau bouton pour sélectionner une plante
                  _buildSettingsCard(
                    icon: Icons.local_florist,
                    title: 'Sélectionner votre plante',
                    subtitle: 'Changez la plante que vous souhaitez suivre',
                    color: const Color(0xFF79C141), // Nuance de vert
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlantHome(
                            isFromSettings:
                                true, // Indique que la page est ouverte depuis les paramètres
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsCard(
                    icon: Icons.logout,
                    title: 'Déconnexion',
                    subtitle: 'Déconnectez-vous de votre compte',
                    color: const Color(0xFF79C141), // Nuance de vert
                    onTap: () {
                      Auth().signOut();
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      default:
        return GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            CategoryCard(
                title: 'Température', icon: Icons.thermostat, value: '25°C'),
            CategoryCard(
                title: 'Humidité', icon: Icons.water_drop, value: '60%'),
            CategoryCard(
                title: 'Humidité du Sol', icon: Icons.grass, value: '45%'),
            CategoryCard(
                title: 'Détection d\'Incendie',
                icon: Icons.local_fire_department,
                value: 'Sécurisé'),
          ],
        );
    }
  }

  // Helper method to build a settings card with animation
  Widget _buildSettingsCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isCardTapped = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          _isCardTapped = false;
        });
        onTap();
      },
      onTapCancel: () {
        setState(() {
          _isCardTapped = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isCardTapped ? 0.95 : 1.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2), // Green shade with opacity
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 30, color: color), // Green icon
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios,
                    size: 20, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedNotificationIcon extends StatefulWidget {
  const AnimatedNotificationIcon({super.key});

  @override
  _AnimatedNotificationIconState createState() =>
      _AnimatedNotificationIconState();
}

class _AnimatedNotificationIconState extends State<AnimatedNotificationIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ScaleTransition(
          scale: _animation,
          child: IconButton(
            icon:
                const Icon(Icons.notifications, color: Colors.black, size: 28),
            onPressed: () {},
          ),
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class ControlWidget extends StatelessWidget {
  final String title;
  final bool isOn;
  final VoidCallback onToggle;

  const ControlWidget(
      {super.key,
      required this.title,
      required this.isOn,
      required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: isOn
                ? [
                    const Color.fromARGB(255, 222, 241, 223),
                    const Color.fromARGB(255, 30, 50, 7)
                  ]
                : [Colors.red, Colors.orange]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 6, spreadRadius: 2)
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title,
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: onToggle,
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: isOn ? Colors.green : Colors.red),
            child: Text(isOn ? 'ON' : 'OFF'),
          ),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;

  const CategoryCard(
      {super.key,
      required this.title,
      required this.icon,
      required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          const Color.fromARGB(255, 254, 254, 254),
          const Color.fromARGB(255, 205, 218, 192)
        ]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 6, spreadRadius: 2)
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: const Color(0xFF79C141)), // Green icon
          SizedBox(height: 10),
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 5, 0, 0))),
          Text(value,
              style: TextStyle(
                  color: const Color(0xFF79C141), // Green text
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
