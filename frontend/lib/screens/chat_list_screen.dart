import 'package:flutter/material.dart';
import 'package:PesalamVa/models/chat.dart';
import 'package:PesalamVa/services/api_service.dart';
import 'package:PesalamVa/screens/chat_screen.dart';
import 'package:PesalamVa/screens/user_list_screen.dart';

class ChatListScreen extends StatefulWidget {
  final String token;

  const ChatListScreen({required this.token, Key? key}) : super(key: key);

  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late ApiService _apiService;
  List<Chat> _chats = [];
  final TextEditingController _secretCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(widget.token);
    _fetchChats();
  }

  void _fetchChats() async {
    try {
      final response = await _apiService.fetchChats();
      setState(() {
        _chats = (response.data as List)
            .map((chat) => Chat.fromJson(chat))
            .toList();
      });
    } catch (e) {
      print('Failed to fetch chats: $e');
    }
  }

  void _showSecretCodeDialog(Chat chat) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Enter Secret Code'),
          content: TextField(
            controller: _secretCodeController,
            decoration: InputDecoration(hintText: "Secret Code"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                _verifySecretCode(chat, _secretCodeController.text);
                Navigator.of(context).pop();
              },
              child: Text('Enter'),
            ),
          ],
        );
      },
    );
  }

  void _verifySecretCode(Chat chat, String secretCode) async {
    try {
      await _apiService.verifySecretCode(chat.id, secretCode);
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ChatScreen(chat: chat, token: widget.token),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid secret code')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PesalamVa')),
      body: ListView.builder(
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(chat.chatName?.substring(0, 1) ?? 'C'),
              ),
              title: Text(chat.chatName ?? 'Chat ${chat.id}'),
              subtitle: Text(chat.latestMessage?.content ?? 'No messages'),
              onTap: () => _showSecretCodeDialog(chat),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => UserListScreen(token: widget.token),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
