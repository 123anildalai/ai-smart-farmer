import 'dart:io';

import 'package:flutter/foundation.dart';

import '../services/api_service.dart';

class PlantProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  File? _selectedImage;
  Map<String, dynamic>? _plantResult;
  Map<String, dynamic>? _diseaseResult;

  bool get isLoading => _isLoading;
  String? get error => _error;
  File? get selectedImage => _selectedImage;
  Map<String, dynamic>? get plantResult => _plantResult;
  Map<String, dynamic>? get diseaseResult => _diseaseResult;

  Future<void> analyzeImage(File image) async {
    _isLoading = true;
    _error = null;
    _selectedImage = image;
    _plantResult = null;
    _diseaseResult = null;
    notifyListeners();

    try {
      _plantResult = await ApiService.predictPlant(image);
      try {
        _diseaseResult = await ApiService.detectDisease(image);
      } catch (_) {
        _diseaseResult = null;
      }
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearResults() {
    _error = null;
    _selectedImage = null;
    _plantResult = null;
    _diseaseResult = null;
    notifyListeners();
  }
}
