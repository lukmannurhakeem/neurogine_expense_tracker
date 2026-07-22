import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageConstant {
  LocalStorageConstant._();

  static const String themeMode = 'theme_mode';
  static const String expenses = 'expenses';
}


class LocalStorageService {
  static SharedPreferences? _prefs;

  // ── Init ───────────────────────────────────────────────────────────────────

  /// Must be awaited in main() before runApp().
  ///
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   await LocalStorageService.init();
  ///   runApp(const MyApp());
  /// }
  /// ```
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Returns the live instance, throwing immediately if [init] was never called.
  /// This makes misuse loud (crash in debug/test) rather than silent (lost data).
  static SharedPreferences get _instance {
    assert(
    _prefs != null,
    'LocalStorageService.init() must be awaited before use.',
    );
    if (_prefs == null) {
      // Release-mode fallback: log and throw so the caller knows something is wrong.
      debugPrint(
        '❌ LocalStorageService: _prefs is null. '
            'Did you forget to await LocalStorageService.init()?',
      );
      throw StateError(
        'LocalStorageService not initialised. '
            'Call and await LocalStorageService.init() in main().',
      );
    }
    return _prefs!;
  }

  // ── String ─────────────────────────────────────────────────────────────────

  static Future<bool> setString(String key, String value) async {
    return _instance.setString(key, value);
  }

  static String getString(String key, {String defaultValue = ''}) {
    return _instance.getString(key) ?? defaultValue;
  }

  // ── Integer ────────────────────────────────────────────────────────────────

  static Future<bool> setInt(String key, int value) async {
    return _instance.setInt(key, value);
  }

  static int getInt(String key, {int defaultValue = 0}) {
    return _instance.getInt(key) ?? defaultValue;
  }

  // ── Double ─────────────────────────────────────────────────────────────────

  static Future<bool> setDouble(String key, double value) async {
    return _instance.setDouble(key, value);
  }

  static double getDouble(String key, {double defaultValue = 0.0}) {
    return _instance.getDouble(key) ?? defaultValue;
  }

  // ── Boolean ────────────────────────────────────────────────────────────────

  static Future<bool> setBool(String key, bool value) async {
    return _instance.setBool(key, value);
  }

  static bool getBool(String key, {bool defaultValue = false}) {
    return _instance.getBool(key) ?? defaultValue;
  }

  // ── String list ────────────────────────────────────────────────────────────

  static Future<bool> setStringList(String key, List<String> value) async {
    return _instance.setStringList(key, value);
  }

  static List<String> getStringList(String key) {
    return _instance.getStringList(key) ?? [];
  }

  // ── JSON object ────────────────────────────────────────────────────────────

  static Future<bool> setJson(String key, Map<String, dynamic> value) async {
    try {
      return _instance.setString(key, json.encode(value));
    } catch (e) {
      debugPrint('❌ LocalStorageService.setJson($key): $e');
      return false;
    }
  }

  static Map<String, dynamic>? getJson(String key) {
    try {
      final raw = _instance.getString(key);
      if (raw == null || raw.isEmpty) return null;
      return json.decode(raw) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('❌ LocalStorageService.getJson($key): $e');
      return null;
    }
  }

  // ── JSON list ──────────────────────────────────────────────────────────────

  static Future<bool> setJsonList(
      String key,
      List<Map<String, dynamic>> value,
      ) async {
    try {
      return _instance.setString(key, json.encode(value));
    } catch (e) {
      debugPrint('❌ LocalStorageService.setJsonList($key): $e');
      return false;
    }
  }

  static List<Map<String, dynamic>> getJsonList(String key) {
    try {
      final raw = _instance.getString(key);
      if (raw == null || raw.isEmpty) return [];
      final decoded = json.decode(raw) as List<dynamic>;
      return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (e) {
      debugPrint('❌ LocalStorageService.getJsonList($key): $e');
      return [];
    }
  }

  // ── Utility ────────────────────────────────────────────────────────────────

  static Future<bool> remove(String key) async {
    return _instance.remove(key);
  }

  static Future<bool> clear() async {
    return _instance.clear();
  }

  static bool containsKey(String key) {
    return _instance.containsKey(key);
  }

  static Set<String> getKeys() {
    return _instance.getKeys();
  }

  // ── Debug ──────────────────────────────────────────────────────────────────

  /// Returns all stored key-value pairs. Only use for debugging.
  static Map<String, dynamic> getAllData() {
    final keys = getKeys();
    return {for (final k in keys) k: _instance.get(k)};
  }
}
