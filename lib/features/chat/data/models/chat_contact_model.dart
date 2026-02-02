import '../../domain/entities/chat_contact.dart';

class ChatContactModel extends ChatContact {
  const ChatContactModel({
    required super.id,
    required super.name,
    required super.avatarUrl,
    required super.lastMessage,
    required super.time,
    required super.unreadCount,
    super.isOnline,
  });

  factory ChatContactModel.fromMap(Map<String, dynamic> map) {
    return ChatContactModel(
      id: map['id'] as String,
      name: map['name'] as String,
      avatarUrl: map['avatarUrl'] as String,
      lastMessage: map['lastMessage'] as String,
      time: DateTime.fromMillisecondsSinceEpoch(map['time'] as int),
      unreadCount: map['unreadCount'] as int,
      isOnline: (map['isOnline'] as int?) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'avatarUrl': avatarUrl,
      'lastMessage': lastMessage,
      'time': time.millisecondsSinceEpoch,
      'unreadCount': unreadCount,
      'isOnline': isOnline ? 1 : 0,
    };
  }
}
