import 'package:frontend/models/user.dart';
import 'package:frontend/models/message.dart';

class Chat {
  final String id;
  final List<User> users;
  final bool isGroupChat;
  final String? chatName;
  final Message? latestMessage;
  final DateTime createdAt;
  final DateTime updatedAt;

  Chat({
    required this.id,
    required this.users,
    required this.isGroupChat,
    this.chatName,
    this.latestMessage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['_id'],
      users: (json['users'] as List)
          .map((userJson) => User.fromJson(userJson))
          .toList(),
      isGroupChat: json['isGroupChat'] ?? false,
      chatName: json['chatName'],
      latestMessage: json['latestMessage'] != null
          ? Message.fromJson(json['latestMessage'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'users': users.map((user) => user.toJson()).toList(),
        'isGroupChat': isGroupChat,
        'chatName': chatName,
        'latestMessage': latestMessage?.toJson(),
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };
}
