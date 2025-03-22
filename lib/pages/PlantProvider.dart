import 'package:flutter/material.dart';

class PlantProvider with ChangeNotifier {
  String? _selectedPlant;

  String? get selectedPlant => _selectedPlant;

  void setSelectedPlant(String plantName) {
    _selectedPlant = plantName;
    notifyListeners();
  }
}
