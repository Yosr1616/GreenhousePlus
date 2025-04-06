import 'package:flutter/material.dart';

class PlantProvider with ChangeNotifier {
  String? _selectedPlant;
  String? _serreId;

  String? get selectedPlant => _selectedPlant;
  String? get serreId => _serreId; // Getter for serreId

  void setSelectedPlant(String plantName) {
    _selectedPlant = plantName;
    notifyListeners();
  }

  void setSerreId(String id) {
    _serreId = id;
    notifyListeners();
  }
}
