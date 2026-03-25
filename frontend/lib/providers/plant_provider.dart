import 'dart:io';

import 'package:flutter/foundation.dart';

import '../services/api_service.dart';

class PlantProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  String? _warning;
  File? _selectedImage;
  Map<String, dynamic>? _plantResult;
  Map<String, dynamic>? _diseaseResult;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get warning => _warning;
  File? get selectedImage => _selectedImage;
  Map<String, dynamic>? get plantResult => _plantResult;
  Map<String, dynamic>? get diseaseResult => _diseaseResult;

  Future<void> analyzeImage(File image) async {
    _isLoading = true;
    _error = null;
    _warning = null;
    _selectedImage = image;
    _plantResult = null;
    _diseaseResult = null;
    notifyListeners();

    try {
      String? plantError;
      String? diseaseError;

      final results = await Future.wait<Map<String, dynamic>?>(
        [
          _safePredictPlant(image, (message) => plantError = message),
          _safeDetectDisease(image, (message) => diseaseError = message),
        ],
      );

      _plantResult = results[0];
      _diseaseResult = results[1];

      final issues = <String>[
        if (plantError != null) 'Plant: $plantError',
        if (diseaseError != null) 'Disease: $diseaseError',
      ];

      if (issues.isNotEmpty) {
        final message = issues.join(' | ');
        if (_plantResult == null && _diseaseResult == null) {
          _error = message;
        } else {
          _warning = message;
        }
      }
    } catch (e) {
      _error = _formatError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearResults() {
    _error = null;
    _warning = null;
    _selectedImage = null;
    _plantResult = null;
    _diseaseResult = null;
    notifyListeners();
  }

  String _formatError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  Future<Map<String, dynamic>?> _safePredictPlant(
    File image,
    void Function(String message) onError,
  ) async {
    try {
      return await ApiService.predictPlant(image);
    } catch (error) {
      onError(_formatError(error));
      return null;
    }
  }

  Future<Map<String, dynamic>?> _safeDetectDisease(
    File image,
    void Function(String message) onError,
  ) async {
    try {
      return await ApiService.detectDisease(image);
    } catch (error) {
      onError(_formatError(error));
      return null;
    }
  }
}
