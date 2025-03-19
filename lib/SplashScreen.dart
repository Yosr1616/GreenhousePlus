import 'package:flutter/material.dart';
import 'package:teste/widget_tree.dart'; // Import WidgetTree

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Add a delay of 3 seconds and then navigate to WidgetTree
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WidgetTree()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          // Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/img1.png'), // Your background image
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Positioned CircularProgressIndicator in the last third of the screen
          Positioned(
            bottom: MediaQuery.of(context).size.height *
                0.2, // Last 1/3 of the page
            left: 0,
            right: 0,
            child: Center(
              child: const CircularProgressIndicator(
                color: Color(0xFF79C141), // Customize the color
              ),
            ),
          ),
        ],
      ),
    );
  }
}
