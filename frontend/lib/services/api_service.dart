import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService([String? token]) {
    _dio.options.baseUrl = 'https://pesalamva-backend.onrender.com/api';
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  Dio get dio => _dio;
}
