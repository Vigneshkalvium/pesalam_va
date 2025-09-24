import 'package:dio/dio.dart';
import './api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<Response> register(String name, String email, String password) async {
    return await _apiService.dio.post('/user', data: {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  Future<Response> login(String email, String password) async {
    return await _apiService.dio.post('/user/login', data: {
      'email': email,
      'password': password,
    });
  }
}
