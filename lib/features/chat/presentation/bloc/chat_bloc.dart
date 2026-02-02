import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/chat_contact.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repository;

  ChatBloc({required this.repository}) : super(ChatInitial()) {
    on<LoadChats>(_onLoadChats);
    on<LoadMessages>(_onLoadMessages);
    on<SendMessage>(_onSendMessage);
  }

  Future<void> _onLoadChats(LoadChats event, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    try {
      final contacts = await repository.getContacts();
      emit(ChatLoaded(contacts));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onLoadMessages(
    LoadMessages event,
    Emitter<ChatState> emit,
  ) async {
    // Ideally we keep the contacts loaded or re-fetch them.
    // For simplicity, we assume we want to show messages.
    // But if we are in MessagesLoaded, we usually also want to know the contacts if we go back.
    // Let's assume this event is called when entering a chat.

    // We need current contacts state if possible.
    List<ChatContact> currentContacts = [];
    if (state is ChatLoaded) {
      currentContacts = (state as ChatLoaded).contacts;
    } else if (state is MessagesLoaded) {
      currentContacts = (state as MessagesLoaded).contacts;
    } else {
      // Fetch if missing
      currentContacts = await repository.getContacts();
    }

    emit(ChatLoading());
    try {
      final messages = await repository.getMessages(event.contactId);
      emit(
        MessagesLoaded(
          contacts: currentContacts,
          messages: messages,
          activeContactId: event.contactId,
        ),
      );
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    try {
      await repository.sendMessage(event.content, event.receiverId);
      // Simulate reply
      // In a real app we might wait or listen to stream.
      // Here we just reload messages.
      add(LoadMessages(event.receiverId));

      // Simulate receiving a message after 1 second
      Future.delayed(const Duration(seconds: 1), () async {
        await repository.receiveMessage(
          "Auto reply to: ${event.content}",
          event.receiverId,
        );
        // If we are still in this chat, reload.
        if (!isClosed) {
          add(LoadMessages(event.receiverId));
        }
      });
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}
