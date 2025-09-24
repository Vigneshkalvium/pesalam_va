import 'package:flutter/material.dart';
import 'package:frontend/models/message.dart';
import 'package:frontend/services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String token;

  ChatScreen({required this.chatId, required this.token});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late Future<List<Message>> _messagesFuture;
  final TextEditingController _messageController = TextEditingController();
  List<Message> _messages = [];

  @override
  void initState() {
    super.initState();
    _messagesFuture = ChatService(widget.token).fetchMessages(widget.chatId);
    _messagesFuture.then((messages) {
      setState(() {
        _messages = messages;
      });
    });
  }

  void _sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      try {
        final sentMessage = await ChatService(widget.token).sendMessage(
          widget.chatId,
          _messageController.text,
        );
        setState(() {
          _messages.add(sentMessage);
        });
        _messageController.clear();
      } catch (e) {
        print('Failed to send message: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send message: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat ${widget.chatId}')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return ListTile(
                  title: Text(message.content),
                  subtitle: Text(message.sender.name),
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
                    decoration: InputDecoration(
                      hintText: 'Enter message',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
