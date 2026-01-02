import 'dart:convert';
import 'package:flutter/services.dart';

class JsonLoader {
  static Future<Map<String, dynamic>> loadJsonAsset(String path) async {
    try {
      final String jsonString = await rootBundle.loadString(path);
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to load JSON from $path: $e');
    }
  }
  
  static Future<List<dynamic>> loadJsonListAsset(String path) async {
    try {
      final String jsonString = await rootBundle.loadString(path);
      return json.decode(jsonString) as List<dynamic>;
    } catch (e) {
      throw Exception('Failed to load JSON list from $path: $e');
    }
  }
}

