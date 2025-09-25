import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService([String? token]) {
    _dio.options.baseUrl = 'http://10.0.2.2:5000/api'; // Use 10.0.2.2 for Android emulator
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  Future<Response> registerUser(String name, String email, String password) {
    return _dio.post('/user', data: {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  Future<Response> loginUser(String email, String password) {
    return _dio.post('/user/login', data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> fetchChats() {
    return _dio.get('/chat');
  }

  Future<Response> createChat(String userId, String secretCode) {
    return _dio.post('/chat', data: {
      'userId': userId,
      'secretCode': secretCode,
    });
  }

  Future<Response> verifySecretCode(String chatId, String secretCode) {
    return _dio.post('/chat/verify', data: {
      'chatId': chatId,
      'secretCode': secretCode,
    });
  }

  Future<Response> getUsers() {
    return _dio.get('/user');
  }
  
  Future<Response> getMessages(String chatId) {
    return _dio.get('/message/$chatId');
  }

  Future<Response> sendMessage(String chatId, String content) {
    return _dio.post('/message', data: {
      'chatId': chatId,
      'content': content,
    });
  }
}