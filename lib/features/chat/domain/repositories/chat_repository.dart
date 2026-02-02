import '../entities/chat_contact.dart';
import '../entities/message.dart';

abstract class ChatRepository {
  Future<List<ChatContact>> getContacts();
  Future<List<Message>> getMessages(String contactId);
  Future<void> sendMessage(String text, String receiverId);
  // Function to simulate an incoming message for the demo
  Future<void> receiveMessage(String text, String senderId);
}
