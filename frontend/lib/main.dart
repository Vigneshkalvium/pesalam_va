import 'package:flutter/material.dart';
import 'package:PesalamVa/screens/chat_list_screen.dart';
import 'package:PesalamVa/screens/login_screen.dart';
import 'package:PesalamVa/screens/register_screen.dart';
import 'package:PesalamVa/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PesalamVa',
      theme: appTheme,
      home: FutureBuilder(
        future: _getToken(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }
          if (snapshot.hasData && snapshot.data != null) {
            return ChatListScreen(token: snapshot.data!);
          }
          return LoginScreen();
        },
      ),
      routes: {
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/chat_list': (context) => const ChatListScreen(
          token: '',
        ), // This will be handled by the home logic
      },
    );
  }
}
