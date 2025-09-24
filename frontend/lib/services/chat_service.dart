import 'package:dio/dio.dart';
import './api_service.dart';
import 'package:frontend/models/chat.dart';
import 'package:frontend/models/message.dart';

class ChatService {
  late ApiService _apiService;

  ChatService(String token) {
    _apiService = ApiService(token);
  }

  Future<List<Chat>> fetchChats() async {
    final response = await _apiService.dio.get('/chat');
    if (response.statusCode == 200) {
      Iterable l = response.data;
      return List<Chat>.from(l.map((model) => Chat.fromJson(model)));
    } else {
      throw Exception('Failed to load chats');
    }
  }

  Future<List<Message>> fetchMessages(String chatId) async {
    final response = await _apiService.dio.get('/message/$chatId');
    if (response.statusCode == 200) {
      Iterable l = response.data;
      return List<Message>.from(l.map((model) => Message.fromJson(model)));
    } else {
      throw Exception('Failed to load messages');
    }
  }

  Future<Message> sendMessage(String chatId, String content) async {
    final response = await _apiService.dio.post('/message', data: {
      'chatId': chatId,
      'content': content,
    });
    if (response.statusCode == 200) {
      return Message.fromJson(response.data);
    } else {
      throw Exception('Failed to send message');
    }
  }
}
