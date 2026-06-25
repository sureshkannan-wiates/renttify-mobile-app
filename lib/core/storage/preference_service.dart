import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preference_service.g.dart';

@riverpod
PreferenceService preferenceService(Ref ref) {
  return PreferenceServiceImpl();
}

class PreferenceKeys {
  PreferenceKeys._();
  static const String appTheme = 'key_app_theme';
  static const String appLanguage = 'key_app_language';
}

abstract class PreferenceService {
  Future<T?> getValue<T>(String key);
  Future<void> setValue<T>(String key, T value);
  Future<bool> clear(String key);
  Future<bool> clearAll();
  Future<bool> containsKey(String key);
}

class PreferenceServiceImpl implements PreferenceService {
  @override
  Future<T?> getValue<T>(String key) async {
    final prefs = await SharedPreferences.getInstance();
    if (T == int) return prefs.getInt(key) as T?;
    if (T == String) return prefs.getString(key) as T?;
    if (T == double) return prefs.getDouble(key) as T?;
    if (T == bool) return prefs.getBool(key) as T?;
    if (T == List<String>) return prefs.getStringList(key) as T?;
    return null;
  }

  @override
  Future<void> setValue<T>(String key, T value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    }
  }

  @override
  Future<bool> clear(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(key);
  }

  @override
  Future<bool> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.clear();
  }

  @override
  Future<bool> containsKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(key);
  }
}
