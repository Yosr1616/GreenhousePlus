import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider
import 'package:teste/SplashScreen.dart'; // Import SplashScreen
import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core
import 'package:teste/pages/PlantProvider.dart'; // Import PlantProvider

Future<void> main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Run the app
  runApp(
    ChangeNotifierProvider(
      create: (_) => PlantProvider(), // Provide PlantProvider
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove debug banner
      theme: ThemeData(
        primarySwatch: Colors.orange, // Your app's theme color
      ),
      home: const SplashScreen(), // Set SplashScreen as the initial route
    );
  }
}
