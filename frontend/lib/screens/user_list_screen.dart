import 'package:flutter/material.dart';
import 'package:PesalamVa/models/user.dart';
import 'package:PesalamVa/models/chat.dart';
import 'package:PesalamVa/services/api_service.dart';
import 'package:PesalamVa/screens/chat_screen.dart';

class UserListScreen extends StatefulWidget {
  final String token;

  const UserListScreen({required this.token, Key? key}) : super(key: key);

  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  late ApiService _apiService;
  List<User> _users = [];
  final TextEditingController _secretCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(widget.token);
    _fetchUsers();
  }

  void _fetchUsers() async {
    try {
      final response = await _apiService.getUsers();
      setState(() {
        _users = (response.data as List)
            .map((user) => User.fromJson(user))
            .toList();
      });
    } catch (e) {
      print('Failed to fetch users: $e');
    }
  }

  void _showSecretCodeDialog(User user) {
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
                _createChat(user, _secretCodeController.text);
                Navigator.of(context).pop();
              },
              child: Text('Create'),
            ),
          ],
        );
      },
    );
  }

  void _createChat(User user, String secretCode) async {
    try {
      final response = await _apiService.createChat(user.id, secretCode);
      final chat = Chat.fromJson(response.data);
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ChatScreen(chat: chat, token: widget.token),
        ),
      );
    } catch (e) {
      print('Failed to create chat: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Chat')),
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          return ListTile(
            leading: CircleAvatar(backgroundImage: user.avatar != null
    ? NetworkImage(user.avatar!)
    : null,
),
            title: Text(user.name),
            subtitle: Text(user.email),
            onTap: () => _showSecretCodeDialog(user),
          );
        },
      ),
    );
  }
}