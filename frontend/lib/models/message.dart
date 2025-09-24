import 'package:frontend/models/user.dart';

class Message {
  final String id;
  final User sender;
  final String content;
  final DateTime timestamp;
  final List<User> readBy;

  Message({
    required this.id,
    required this.sender,
    required this.content,
    required this.timestamp,
    required this.readBy,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'],
      sender: User.fromJson(json['sender']),
      content: json['content'],
      timestamp: DateTime.parse(json['createdAt']),
      readBy: (json['readBy'] as List)
          .map((userJson) => User.fromJson(userJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'sender': sender.toJson(),
        'content': content,
        'createdAt': timestamp.toIso8601String(),
        'readBy': readBy.map((user) => user.toJson()).toList(),
      };
}
