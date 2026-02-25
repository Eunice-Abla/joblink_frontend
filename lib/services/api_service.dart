import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  static const String baseUrl = "http://10.0.2.2:8080/api"; // For Android Emulator
  // static const String baseUrl = "http://localhost:8080/api"; // For Web/iOS simulator

  String? _token;

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> get _headers => {
        "Content-Type": "application/json",
        if (_token != null) "Authorization": "Bearer $_token",
      };

  Future<http.Response> get(String endpoint) async {
    return await http.get(Uri.parse("$baseUrl$endpoint"), headers: _headers);
  }

  Future<http.Response> post(String endpoint, dynamic data) async {
    return await http.post(
      Uri.parse("$baseUrl$endpoint"),
      headers: _headers,
      body: jsonEncode(data),
    );
  }

  Future<http.Response> put(String endpoint, dynamic data) async {
    return await http.put(
      Uri.parse("$baseUrl$endpoint"),
      headers: _headers,
      body: jsonEncode(data),
    );
  }

  Future<http.Response> delete(String endpoint) async {
    return await http.delete(Uri.parse("$baseUrl$endpoint"), headers: _headers);
  }
}
