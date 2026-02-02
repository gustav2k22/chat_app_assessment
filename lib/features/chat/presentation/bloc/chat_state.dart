part of 'chat_bloc.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<ChatContact> contacts;

  const ChatLoaded(this.contacts);

  @override
  List<Object> get props => [contacts];
}

class MessagesLoaded extends ChatState {
  final List<ChatContact>
  contacts; // Keep contacts to not lose list state if we want to preserve partial state
  final List<Message> messages;
  final String activeContactId;

  const MessagesLoaded({
    required this.contacts,
    required this.messages,
    required this.activeContactId,
  });

  @override
  List<Object> get props => [contacts, messages, activeContactId];
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);

  @override
  List<Object> get props => [message];
}
