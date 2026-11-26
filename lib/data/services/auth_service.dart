import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  @override
  String toString() => message;
}

class AuthService {
  // === Ajuste conforme o seu back-end ===
  // Emulador Android: 10.0.2.2 aponta para o localhost do seu computador.
  // Celular físico: use o IP da sua máquina na rede (ex.: http://192.168.0.10:8080).
  static const String baseUrl = 'http://10.0.2.2:5060';
  static const String loginPath = '/auth/login';
  static const String emailField = 'email'; // nome do campo no LoginDTO
  static const String passwordField = 'password'; // nome do campo no LoginDTO
  // ======================================

  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'token';

  Future<void> login(String email, String password) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl$loginPath'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({emailField: email, passwordField: password}),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw AuthException('E-mail ou senha incorretos. Confira e tente de novo.');
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AuthException(
          'Não foi possível entrar agora. Tente novamente em instantes.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final token = data['token'] ?? data['accessToken'] ?? data['jwt'];
    if (token == null) {
      throw AuthException('Resposta do servidor sem token de acesso.');
    }
    await _storage.write(key: _tokenKey, value: token as String);
  }

  Future<String?> getToken() => _storage.read(key: _tokenKey);

  Future<void> logout() => _storage.delete(key: _tokenKey);
}
