part of 'chat_bloc.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

class LoadChats extends ChatEvent {}

class LoadMessages extends ChatEvent {
  final String contactId;
  const LoadMessages(this.contactId);
  @override
  List<Object> get props => [contactId];
}

class SendMessage extends ChatEvent {
  final String content;
  final String receiverId;
  const SendMessage({required this.content, required this.receiverId});
  @override
  List<Object> get props => [content, receiverId];
}
