import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService([String? token]) {
    _dio.options.baseUrl = 'http://192.168.1.50:5000/api';
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  Dio get dio => _dio;
}
