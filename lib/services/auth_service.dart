import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final String baseUrl = 'https://693c0a6fb762a4f15c3f384a.mockapi.io/api/v1/users';

  Future<bool> register(String nama, String email, String password, String role) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'content-type': 'application/json'},
        body: jsonEncode({
          'nama': nama,
          'username': email, 
          'password': password,
          'role': role,
        }),
      );
      print("Daftar Status: ${response.statusCode}");
      return response.statusCode == 201;
    } catch (e) {
      print("Error Daftar: $e");
      return false;
    }
  }

  // LOGIN
  Future<bool> login(String email, String password) async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      
      if (response.statusCode == 200) {
        List<dynamic> users = jsonDecode(response.body);
        
        var user = users.firstWhere(
          (u) => u['username'] == email && u['password'] == password,
          orElse: () => null,
        );

        if (user != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_nama', user['nama']);
          await prefs.setString('user_role', user['role']);
          return true; 
        }
      }
    } catch (e) {
      print("Error Login: $e");
    }
    return false; 
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}