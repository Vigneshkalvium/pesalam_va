import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:PesalamVa/models/chat.dart';
import 'package:PesalamVa/models/message.dart';
import 'package:PesalamVa/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/io.dart';

class ChatScreen extends StatefulWidget {
  final Chat chat;
  final String token;

  const ChatScreen({required this.chat, required this.token, Key? key})
    : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late ApiService _apiService;
  late IOWebSocketChannel _channel;
  List<Message> _messages = [];
  final TextEditingController _messageController = TextEditingController();
  String? _userId;

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(widget.token);
    _fetchMessages();
    _loadUserId();
    _channel = IOWebSocketChannel.connect('ws://10.0.2.2:5000');
    _channel.stream.listen((message) {
      final decodedMessage = jsonDecode(message);
      if (decodedMessage['chatId'] == widget.chat.id) {
        setState(() {
          _messages.insert(0, Message.fromJson(decodedMessage));
        });
      }
    });
  }

  void _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userId = prefs.getString('userId');
    });
  }

  void _fetchMessages() async {
    try {
      final response = await _apiService.getMessages(widget.chat.id);
      setState(() {
        _messages = (response.data as List)
            .map((msg) => Message.fromJson(msg))
            .toList()
            .reversed
            .toList();
      });
    } catch (e) {
      print('Failed to fetch messages: $e');
    }
  }

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      _apiService.sendMessage(widget.chat.id, _messageController.text);
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.chat.chatName ?? 'Chat')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isMe = message.sender.id == _userId;
                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Theme.of(context).primaryColor
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      message.content,
                      style: TextStyle(
                        color: isMe ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(hintText: 'Enter message'),
                  ),
                ),
                IconButton(icon: Icon(Icons.send), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _channel.sink.close();
    super.dispose();
  }
}
