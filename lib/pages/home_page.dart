import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'Settings/ProfileEditPage.dart';
import 'Settings/NotificationPreferencesPage.dart';
import 'Settings/ContactAdminPage.dart';
import '../auth.dart';
import 'package:teste/pages/PlantProvider.dart';
import 'package:teste/pages/ChoosePlant.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:teste/pages/login.register.dart';
import 'acceuil.dart';
import 'controle.dart';
import 'statistique.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        switchTheme: SwitchThemeData(
          thumbColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.selected)) {
              return const Color(0xFF79C141);
            }
            return Colors.grey;
          }),
          trackColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.selected)) {
              return const Color(0xFF79C141).withOpacity(0.5);
            }
            return Colors.grey.withOpacity(0.5);
          }),
        ),
      ),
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
  bool _isCardTapped = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final plantProvider = Provider.of<PlantProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFE3EADC),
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
                    height: _selectedIndex == 3 ? 100 : 120,
                  ),
                  if (_selectedIndex != 3) const SizedBox(height: 10),
                  if (_selectedIndex != 3)
                    Text(
                      plantProvider.selectedPlant ?? 'No plant selected',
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
            Expanded(child: _getPageContent()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF79C141),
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
        return const ControlePage();
      case 2:
        return const StatistiquePage();
      case 3:
        return Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildSettingsCard(
                    icon: Icons.person,
                    title: 'Profil Utilisateur',
                    subtitle: 'Modifiez les informations de votre profil',
                    color: const Color(0xFF79C141),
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
                    title: 'Notifications',
                    subtitle: 'Personnalisez les alertes',
                    color: const Color(0xFF79C141),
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
                    icon: Icons.local_florist,
                    title: 'Sélectionner votre plante',
                    subtitle: 'Changez la plante que vous souhaitez suivre',
                    color: const Color(0xFF79C141),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlantHome(
                            isFromSettings: true,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsCard(
                    icon: Icons.contact_support,
                    title: 'Contacter l\'Administrateur',
                    subtitle: 'Contactez l\'administrateur',
                    color: const Color(0xFF79C141),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ContactAdminPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsCard(
                    icon: Icons.logout,
                    title: 'Déconnexion',
                    subtitle: 'Déconnectez-vous de votre compte',
                    color: const Color(0xFF79C141),
                    onTap: () async {
                      await Auth().signOut();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      default:
        return const AcceuilPage();
    }
  }

  Widget _buildSettingsCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isCardTapped = true),
      onTapUp: (_) {
        setState(() => _isCardTapped = false);
        onTap();
      },
      onTapCancel: () => setState(() => _isCardTapped = false),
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
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 30, color: color),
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
              border: Border.all(
                  color: const Color.fromARGB(255, 255, 255, 255), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
