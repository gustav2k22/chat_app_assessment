import 'package:equatable/equatable.dart';

class ChatContact extends Equatable {
  final String id;
  final String name;
  final String avatarUrl;
  final String lastMessage;
  final DateTime time;
  final int unreadCount;
  final bool isOnline;

  const ChatContact({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    this.isOnline = false,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    avatarUrl,
    lastMessage,
    time,
    unreadCount,
    isOnline,
  ];
}
