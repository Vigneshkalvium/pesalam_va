import 'package:dio/dio.dart';
import './api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<Response> register(String name, String email, String password) {
    return _apiService.registerUser(name, email, password);
  }

  Future<Response> login(String email, String password) {
    return _apiService.loginUser(email, password);
  }
}