import '../../domain/entities/chat_contact.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/local_chat_data_source.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final LocalChatDataSource dataSource;

  ChatRepositoryImpl(this.dataSource);

  @override
  Future<List<ChatContact>> getContacts() async {
    return await dataSource.getContacts();
  }

  @override
  Future<List<Message>> getMessages(String contactId) async {
    return await dataSource.getMessages(contactId);
  }

  @override
  Future<void> receiveMessage(String text, String senderId) async {
    final message = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: senderId,
      receiverId: 'me',
      content: text,
      timestamp: DateTime.now(),
      isRead: false,
    );
    await dataSource.saveMessage(message);
  }

  @override
  Future<void> sendMessage(String text, String receiverId) async {
    final message = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'me',
      receiverId: receiverId,
      content: text,
      timestamp: DateTime.now(),
      isRead: true,
    );
    await dataSource.saveMessage(message);
  }
}
