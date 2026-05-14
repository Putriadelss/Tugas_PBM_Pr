// lib/services/storage_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _tokenKey = 'auth_token';
  static const String _nimKey = 'user_nim';

  static Future<void> saveToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, value);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_nimKey);
  }

  // ✅ TAMBAH: Simpan NIM
  static Future<void> saveNim(String nim) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nimKey, nim);
  }

  // ✅ TAMBAH: Ambil NIM
  static Future<String?> getNim() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nimKey);
  }
}