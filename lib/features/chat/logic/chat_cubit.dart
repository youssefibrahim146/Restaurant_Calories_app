import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/group/models/join_group_request.dart';
import 'package:restaurant_calorie/core/shared/group/repo/groups_repo.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_request.dart';
import 'package:restaurant_calorie/features/chat/data/repo/chat_repo.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/models/member.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import '../data/models/get_conversation_messages_response.dart';
import 'chat_state.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo _chatRepo;
  final GroupsRepo _groupRepo;
  final SocketService _socketService;
  final UserCubit _userCubit;

  ChatCubit(this._chatRepo, this._groupRepo, this._socketService, this._userCubit)
    : super(const ChatState.initial());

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
    print("🔵 ChatCubit: selectConversation called for ${conversation.id}");
    print("📋 Conversation members: ${conversation.members.length}");
    for (var member in conversation.members) {
      print(
        "  - Member: userId=${member.userId}, user=${member.user}, fullName=${member.user?.fullName}",
      );
    }

    emit(ChatState.loading());

    // Leave previous conversation if any
    if (_currentConversationId != null && _userId != null) {
      print("🔴 Leaving previous conversation: $_currentConversationId");
      _socketService.leaveConversation(_currentConversationId!, _userId!);
    }

    _currentConversationId = conversation.id;

    await initUser();

    print("👤 User ID: $_userId");

    // Remove previous handlers (if any)
    if (_newMessageHandler != null) {
      _socketService.off("newMessage", _newMessageHandler);
      _newMessageHandler = null;
    }
    if (_typingHandler != null) {
      _socketService.off("typing", _typingHandler);
      _typingHandler = null;
    }

    // Join the conversation room via socket FIRST
    print("🟢 Joining conversation room: ${conversation.id}");
    _socketService.joinConversation(conversation.id, _userId!);

    // Wait for the join to complete on the server
    await Future.delayed(const Duration(milliseconds: 500));

    // Handle ALL messages from socket (including your own)
    _newMessageHandler = (data) {
      print("📨 Socket received newMessage: $data");
      print("🔍 Data keys: ${data.keys}");
      print("🔍 senderId: ${data['senderId']}");
      print("🔍 sender object: ${data['sender']}");

      if (data['conversationId'] != conversation.id) {
        print(
          "❌ Message for different conversation. Expected: ${conversation.id}, Got: ${data['conversationId']}",
        );
        return;
      }

      // Find the sender in the conversation members
      final senderId = data['senderId'];
      print("🔍 Looking for senderId=$senderId in ${conversation.members.length} members");

      Member? senderMember;
      try {
        senderMember = conversation.members.firstWhere((member) {
          print("  - Checking member: userId=${member.userId}, user=${member.user}");
          return member.userId == senderId;
        });
        print("✅ Found member: $senderMember");
      } catch (e) {
        print("❌ Could not find member with senderId=$senderId: $e");
      }

      String senderName = AppStrings.me;
      if (senderMember?.user?.fullName != null) {
        senderName = senderMember!.user!.fullName;
      } else if (data['sender'] != null && data['sender']['fullName'] != null) {
        senderName = data['sender']['fullName'];
        print("⚠️ Using sender name from socket data: $senderName");
      }

      final newMessage = Message(
        id: data['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
        content: data['content'],
        createdAt: data['createdAt'],
        conversationId: conversation.id,
        senderId: senderId,
        sender: Sender(id: senderId!, fullName: senderName),
        isMe: senderId == _userId,
      );

      List<Message> updatedMessages = [];
      state.maybeMap(
        loaded: (loadedState) => updatedMessages = List.from(loadedState.messages),
        orElse: () {},
      );

      // Prevent duplicates
      if (!updatedMessages.any((m) => m.id == newMessage.id)) {
        print("✅ Adding new message to UI");
        updatedMessages.insert(0, newMessage);
        emit(ChatState.loaded(List.from(updatedMessages)));
      } else {
        print("⚠️ Duplicate message prevented");
      }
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
        // Safely get sender name
        String senderName = "Someone";
        try {
          final member = conversation.members.firstWhere(
            (member) => member.userId == data['userId'],
            orElse: () => conversation.members.first,
          );
          senderName = member.user?.fullName ?? "Someone";
        } catch (e) {
          print("⚠️ Could not find typing user in members list: $e");
        }

        final typingMessage = Message(
          id: 'typing_${data['userId']}',
          content: 'Typing...',
          createdAt: DateTime.now().toIso8601String(),
          conversationId: conversation.id,
          senderId: data['userId'],
          sender: Sender(id: data['userId'], fullName: senderName),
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
    print("🎧 Adding socket listeners");
    _socketService.on("newMessage", _newMessageHandler!);
    _socketService.on("typing", _typingHandler!);

    // Load messages from REST API
    print("📡 Fetching messages from API");
    final result = await _chatRepo.getConversationMessages(conversation.id);

    result.when(
      success: (response) {
        print("✅ Messages loaded: ${response.messages?.length ?? 0}");
        final messages = response.messages!
            .map((message) => message.copyWith(isMe: message.senderId == _userId))
            .toList()
            .reversed
            .toList();

        emit(ChatState.loaded(messages));
      },
      failure: (error) {
        print("❌ Error loading messages: ${error.message}");
        emit(ChatState.error(error.message!));
      },
    );
  }

  /// Send message via REST API (backend emits socket)
  void sendMessage(Conversation conversation) async {
    final content = contentController.text.trim();
    if (content.isEmpty) return;

    print("📤 Sending message: $content");
    contentController.clear();

    await initUser();

    // Simply send to backend - let socket handle the UI update
    final response = await _chatRepo.sendMessage(
      SendMessageRequest(content: content),
      conversation.id,
    );

    response.when(
      success: (data) {
        print("✅ Message sent successfully");
        // Do nothing - socket will handle it
      },
      failure: (error) {
        print('❌ Failed to send message: ${error.message}');
        // Optionally emit an error state or show a snackbar
      },
    );
  }

  /// Call this when leaving the chat
  void leaveConversation() async {
    if (_currentConversationId == null || _userId == null) return;

    print("🔴 Leaving conversation: $_currentConversationId");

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

  void selectGroup(Conversation group) async {
    emit(ChatState.loading());

    await initUser();

    // Leave previous group if any
    if (_currentConversationId != null && _userId != null) {
      _socketService.leaveGroup(_currentConversationId!, _userId!);
    }

    _currentConversationId = group.id;

    if (_newMessageHandler != null) {
      _socketService.off("newGroupMessage", _newMessageHandler);
      _newMessageHandler = null;
    }

    if (_typingHandler != null) {
      _socketService.off("groupTyping", _typingHandler);
      _typingHandler = null;
    }

    // Join the group room via socket
    _socketService.joinGroup(group.id, _userId!);

    // Wait for the join to complete on the server
    await Future.delayed(const Duration(milliseconds: 500));

    // Handle ALL group messages from socket (including your own)
    _newMessageHandler = (data) {
      final messageData = data['message'];
      if (messageData['groupId'] != group.id) return;

      final newMessage = Message(
        id: messageData['id'],
        content: messageData['content'],
        createdAt: messageData['createdAt'],
        conversationId: group.id,
        senderId: messageData['senderId'],
        sender: Sender(
          id: messageData['sender']['id'],
          fullName: messageData['sender']['fullName'],
        ),
        isMe: messageData['senderId'] == _userId,
      );

      List<Message> updatedMessages = [];
      state.maybeMap(
        loaded: (loadedState) => updatedMessages = List.from(loadedState.messages),
        orElse: () {},
      );

      // Prevent duplicates
      if (!updatedMessages.any((m) => m.id == newMessage.id)) {
        updatedMessages.insert(0, newMessage);
        emit(ChatState.loaded(List.from(updatedMessages)));
      }
    };

    _socketService.on("newGroupMessage", _newMessageHandler!);

    _typingHandler = (data) {
      if (data['groupId'] != group.id || data['userId'] == _userId) return;

      List<Message> updatedMessages = [];
      state.maybeMap(
        loaded: (loadedState) => updatedMessages = List.from(loadedState.messages),
        orElse: () {},
      );

      if (!updatedMessages.any((m) => m.id == 'typing_${data['userId']}')) {
        // Safely get sender name
        String senderName = "Someone";
        try {
          final member = group.members.firstWhere(
            (member) => member.userId == data['userId'],
            orElse: () => group.members.first,
          );
          senderName = member.user?.fullName ?? "Someone";
        } catch (e) {
          print("⚠️ Could not find typing user in group members list: $e");
        }

        final typingMessage = Message(
          id: 'typing_${data['userId']}',
          content: 'Typing...',
          createdAt: DateTime.now().toIso8601String(),
          conversationId: group.id,
          senderId: data['userId'],
          sender: Sender(id: data['userId'], fullName: senderName),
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

    _socketService.on("groupTyping", _typingHandler!);

    final groupMessages = await _groupRepo.getGroupMessages(group.id);
    groupMessages.when(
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

  void sendGroupMessage(Conversation group) async {
    final content = contentController.text.trim();
    if (content.isEmpty) return;
    contentController.clear();

    final userId = await _userCubit.getUserId();
    if (userId == null) return;

    // Simply send to backend - let socket handle the UI update
    final response = await _groupRepo.sendMessage(
      SendMessageRequest(groupId: group.id, content: content),
    );

    response.when(
      success: (data) {
        // Do nothing - socket will handle it
      },
      failure: (error) {
        print('Failed to send group message: ${error.message}');
      },
    );
  }

  void checkIsMember(Conversation group) async {
    emit(ChatState.membersLoading());
    final result = await _groupRepo.getGroupMembers(group.id);
    result.when(
      success: (response) async {
        final userId = await _userCubit.getUserId();
        final bool isMember = response.members.any((member) => member.userId == userId);
        if (isMember) {
          selectGroup(group);
        } else {
          emit(ChatState.notAMember());
        }
      },
      failure: (error) => emit(ChatState.error(error.message!)),
    );
  }

  void joinGroup(Conversation group) async {
    emit(ChatState.membersLoading());
    final result = await _groupRepo.joinGroup(JoinGroupRequest(groupId: group.id));
    result.when(
      success: (response) {
        selectGroup(group);
      },
      failure: (error) => emit(ChatState.error(error.message!)),
    );
  }

  @override
  Future<void> close() {
    leaveConversation();
    contentController.dispose();
    return super.close();
  }
}
