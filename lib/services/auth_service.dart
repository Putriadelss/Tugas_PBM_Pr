// lib/services/auth_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_service.dart';
import 'storage_service.dart';

class AuthService {
  static Future<bool> login(String username, String password) async {
    try {
      final url = Uri.parse('${ApiService.baseUrl}/api/auth/login');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String token = data['data']['token'];
        
        await StorageService.saveToken(token);
        await StorageService.saveNim(username); // ✅ SIMPAN NIM
        
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}