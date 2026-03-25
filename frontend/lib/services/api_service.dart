// Handles all HTTP communication with the FastAPI backend
// Change BASE_URL when deploying to Render/Railway

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ApiService {
  // For Render, pass --dart-define=API_BASE_URL=https://your-service.onrender.com
  // Keep the default pointed at Android emulator localhost for local development.
  static const String BASE_URL = String.fromEnvironment(
    "API_BASE_URL",
    defaultValue: "http://10.0.2.2:8000",
  );

  // POST image to /predict-plant, return decoded JSON
  static Future<Map<String, dynamic>> predictPlant(File image) async {
    final req = http.MultipartRequest(
      "POST",
      Uri.parse("$BASE_URL/predict-plant"),
    );
    req.files.add(await http.MultipartFile.fromPath("file", image.path));

    final streamed = await req.send().timeout(const Duration(seconds: 30));
    final body = await http.Response.fromStream(streamed);

    if (body.statusCode != 200) {
      throw Exception("Server error ${body.statusCode}");
    }
    return json.decode(body.body) as Map<String, dynamic>;
  }

  // POST image to /detect-disease, return decoded JSON
  static Future<Map<String, dynamic>> detectDisease(File image) async {
    final req = http.MultipartRequest(
      "POST",
      Uri.parse("$BASE_URL/detect-disease"),
    );
    req.files.add(await http.MultipartFile.fromPath("file", image.path));

    final streamed = await req.send().timeout(const Duration(seconds: 30));
    final body = await http.Response.fromStream(streamed);

    if (body.statusCode != 200) {
      throw Exception("Server error ${body.statusCode}");
    }
    return json.decode(body.body) as Map<String, dynamic>;
  }
}
