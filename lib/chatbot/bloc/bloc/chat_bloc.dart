import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatInitial()) {
    on<SendMessage>(_onSendMessage);
  }

  void _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    final currentState = state;

    List<ChatMessage> updatedMessages = [];

    if (currentState is ChatLoaded) {
      updatedMessages = List.from(currentState.messages);
    }

    // User message
    updatedMessages.add(
      ChatMessage(text: event.message, isUser: true),
    );

    emit(ChatLoaded(updatedMessages));

    // Simulated AI reply (replace later with API)
    await Future.delayed(const Duration(seconds: 1));

    updatedMessages.add(
      const ChatMessage(
        text: "This is a demo AI response 🤖",
        isUser: false,
      ),
    );

    emit(ChatLoaded(updatedMessages));
  }
}
