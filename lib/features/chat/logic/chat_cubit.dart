import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_request.dart';
import 'package:restaurant_calorie/features/chat/data/repo/chat_repo.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import '../data/models/get_conversation_messages_response.dart';
import 'chat_state.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';

class ChatCubit extends Cubit<ChatState> {
  final UserCubit _userCubit;
  final ChatRepo _repo;
  final SocketService _socketService;

  ChatCubit(this._repo, this._socketService, this._userCubit) : super(const ChatState.initial());

  TextEditingController contentController = TextEditingController();
  String? _currentConversationId;
  String? _userId;
  void Function(dynamic)? _newMessageHandler;
  void Function(dynamic)? _typingHandler;

  /// Call this once after user login to get their ID
  Future<void> initUser() async {
    _userId ??= await _userCubit.getUserId();
  }

  /// Select conversation and load messages
  void selectConversation(Conversation conversation) async {
    emit(ChatState.loading());

    _currentConversationId = conversation.id;

    await initUser();

    // Join the socket room
    // _socketService.joinConversation(conversation.id, _userId!);

    // Remove previous handlers (if any)
    if (_newMessageHandler != null) {
      _socketService.off("newMessage", _newMessageHandler);
    }
    if (_typingHandler != null) {
      _socketService.off("typing", _typingHandler);
    }

    // Listen for new messages from socket
    // _socketService.on("newMessage", (data) {
    //   if (data['conversationId'] != conversation.id) return;
    //
    //   final newMessage = Message(
    //     id: DateTime.now().millisecondsSinceEpoch.toString(),
    //     content: data['content'],
    //     createdAt: data['createdAt'],
    //     conversationId: conversation.id,
    //     senderId: data['senderId'],
    //     sender: Sender(
    //       id: data['senderId']!,
    //       fullName: conversation.members
    //           .firstWhere((member) => member.userId == data['senderId'])
    //           .user!
    //           .fullName,
    //     ),
    //     isMe: data['senderId'] == _userId,
    //   );
    //
    //   List<Message> updatedMessages = [];
    //   state.maybeMap(
    //     loaded: (loadedState) {
    //       updatedMessages = List<Message>.from(loadedState.messages);
    //     },
    //     orElse: () {},
    //   );
    //
    //   updatedMessages.insert(0, newMessage);
    //   emit(ChatState.loaded(List.from(updatedMessages)));
    // });

    // _socketService.on("typing", (data) {
    //   if (data['conversationId'] != conversation.id || data['userId'] == _userId) return;
    //
    //   List<Message> updatedMessages = [];
    //   state.maybeMap(
    //     loaded: (loadedState) {
    //       updatedMessages = List<Message>.from(loadedState.messages);
    //
    //       // Only add typing message if not already in the list
    //       if (!updatedMessages.any((m) => m.id == 'typing_${data['userId']}')) {
    //         final typingMessage = Message(
    //           id: 'typing_${data['userId']}',
    //           content: 'Typing...',
    //           createdAt: DateTime.now().toIso8601String(),
    //           conversationId: conversation.id,
    //           senderId: data['userId'],
    //           sender: Sender(
    //             id: data['userId'],
    //             fullName: conversation.members
    //                 .firstWhere((member) => member.userId == data['userId'])
    //                 .user!
    //                 .fullName,
    //           ),
    //           isMe: false,
    //           isTyping: true,
    //         );
    //         updatedMessages.insert(0, typingMessage);
    //         emit(ChatState.loaded(List.from(updatedMessages)));
    //       }
    //     },
    //     orElse: () {},
    //   );
    //
    //   Future.delayed(const Duration(seconds: 3), () {
    //     state.maybeMap(
    //       loaded: (loadedState) {
    //         final messagesWithoutTyping = loadedState.messages
    //             .where((m) => m.id != 'typing_${data['userId']}')
    //             .toList();
    //         emit(ChatState.loaded(messagesWithoutTyping));
    //       },
    //       orElse: () {},
    //     );
    //   });
    // });

    _newMessageHandler = (data) {
      if (data['conversationId'] != conversation.id) return;

      final newMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: data['content'],
        createdAt: data['createdAt'],
        conversationId: conversation.id,
        senderId: data['senderId'],
        sender: Sender(
          id: data['senderId']!,
          fullName: conversation.members
              .firstWhere((member) => member.userId == data['senderId'])
              .user!
              .fullName,
        ),
        isMe: data['senderId'] == _userId,
      );

      List<Message> updatedMessages = [];
      state.maybeMap(
        loaded: (loadedState) => updatedMessages = List.from(loadedState.messages),
        orElse: () {},
      );

      updatedMessages.insert(0, newMessage);
      emit(ChatState.loaded(List.from(updatedMessages)));
    };

    _typingHandler = (data) {
      if (data['conversationId'] != conversation.id || data['userId'] == _userId) return;

      List<Message> updatedMessages = [];
      state.maybeMap(
        loaded: (loadedState) => updatedMessages = List.from(loadedState.messages),
        orElse: () {},
      );

      // Add typing indicator if not already present
      if (!updatedMessages.any((m) => m.id == 'typing_${data['userId']}')) {
        final typingMessage = Message(
          id: 'typing_${data['userId']}',
          content: 'Typing...',
          createdAt: DateTime.now().toIso8601String(),
          conversationId: conversation.id,
          senderId: data['userId'],
          sender: Sender(
            id: data['userId'],
            fullName: conversation.members
                .firstWhere((member) => member.userId == data['userId'])
                .user!
                .fullName,
          ),
          isMe: false,
          isTyping: true,
        );
        updatedMessages.insert(0, typingMessage);
        emit(ChatState.loaded(List.from(updatedMessages)));
      }

      Future.delayed(const Duration(seconds: 3), () {
        state.maybeMap(
          loaded: (loadedState) {
            final messagesWithoutTyping = loadedState.messages
                .where((m) => m.id != 'typing_${data['userId']}')
                .toList();
            emit(ChatState.loaded(messagesWithoutTyping));
          },
          orElse: () {},
        );
      });
    };

    // Add handlers
    _socketService.on("newMessage", _newMessageHandler!);
    _socketService.on("typing", _typingHandler!);

    // Load messages from REST API
    final result = await _repo.getConversationMessages(conversation.id);

    result.when(
      success: (response) {
        final messages = response.messages!
            .map((message) => message.copyWith(isMe: message.senderId == _userId))
            .toList()
            .reversed
            .toList();

        emit(ChatState.loaded(messages));
      },
      failure: (error) => emit(ChatState.error(error.message!)),
    );
  }

  /// Send message via REST API (backend emits socket)
  void sendMessage(Conversation conversation) async {
    final content = contentController.text.trim();
    if (content.isEmpty) return;
    contentController.clear();

    await initUser();

    // Optimistic UI: add temp message
    List<Message> updatedMessages = [];
    state.maybeMap(
      loaded: (loadedState) {
        updatedMessages = List<Message>.from(loadedState.messages);
      },
      orElse: () {},
    );

    final tempMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      createdAt: DateTime.now().toIso8601String(),
      conversationId: conversation.id,
      senderId: _userId!,
      sender: Sender(
        id: _userId!,
        fullName: conversation.members
            .firstWhere((member) => member.userId == _userId)
            .user!
            .fullName,
      ),
    );

    updatedMessages.insert(0, tempMessage.copyWith(isMe: true));
    emit(ChatState.loaded(List.from(updatedMessages)));

    // Call REST API
    final response = await _repo.sendMessage(SendMessageRequest(content: content), conversation.id);

    response.when(
      success: (data) {
        final serverMessage = Message(
          id: data.data!.id,
          content: content,
          createdAt: data.data!.createdAt,
          conversationId: data.data!.conversationId,
          senderId: data.data!.senderId,
          sender: Sender(
            id: data.data!.senderId,
            fullName: conversation.members
                .firstWhere((member) => member.userId == data.data!.senderId)
                .user!
                .fullName,
          ),
        );

        // Replace temp message with server message
        final index = updatedMessages.indexWhere((m) => m.id == tempMessage.id);
        if (index != -1) updatedMessages[index] = serverMessage.copyWith(isMe: true);
        emit(ChatState.loaded(List.from(updatedMessages)));
      },
      failure: (error) {
        // Remove temp message if REST fails
        updatedMessages.removeWhere((m) => m.id == tempMessage.id);
        emit(ChatState.loaded(List.from(updatedMessages)));
        print(error.message);
      },
    );
  }

  /// Call this when leaving the chat
  void leaveConversation() async {
    if (_currentConversationId == null || _userId == null) return;

    // Remove only ChatCubit handlers
    if (_newMessageHandler != null) {
      _socketService.off("newMessage", _newMessageHandler);
      _newMessageHandler = null;
    }
    if (_typingHandler != null) {
      _socketService.off("typing", _typingHandler);
      _typingHandler = null;
    }

    _currentConversationId = null;
  }

  /// Emit typing to socket
  void emitTyping() async {
    if (_currentConversationId == null || _userId == null) return;
    _socketService.typing(_currentConversationId!, _userId!);
  }

  @override
  Future<void> close() {
    leaveConversation();
    contentController.dispose();
    return super.close();
  }
}
