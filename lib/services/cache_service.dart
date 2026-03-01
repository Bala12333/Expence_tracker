import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CacheService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveData(String key, dynamic value) async {
    _prefs.setString(key, jsonEncode(value));
  }

  static dynamic getData(String key) {
    String? jsonString = _prefs.getString(key);
    return jsonString != null ? jsonDecode(jsonString) : null;
  }

  static Future<void> removeData(String key) async {
    _prefs.remove(key);
  }
}