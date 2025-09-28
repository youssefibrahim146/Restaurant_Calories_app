import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/repo/conversation_repo.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_state.dart';
import '../../../core/shared/user/logic/user_cubit.dart';

class ConversationsCubit extends Cubit<ConversationsState> {
  final UserCubit _userCubit;
  final ConversationRepo _repo;
  final SocketService _socketService;

  ConversationsCubit(this._repo, this._socketService, this._userCubit)
    : super(const ConversationsState.initial()) {
    connect();
  }

  List<Conversation>? conversations;
  String? _userId;

  void Function(dynamic)? _newMessageHandler;

  void connect() async {
    final token = await _userCubit.getUserToken();
    _socketService.connect(token);
  }

  /// Load conversations from REST API
  void loadConversations() async {
    if (conversations != null) {
      emit(ConversationsState.loaded(conversations!));
      _listenToMessages(); // start socket listener
      return;
    }

    emit(const ConversationsState.loading());

    final result = await _repo.getConversations();

    result.when(
      success: (response) async {
        _userId ??= await _userCubit.getUserId();

        final loadedConversations = response.conversations!.map((conversation) {
          final otherMember = conversation.members.firstWhere((member) => member.userId != _userId);
          return conversation.copyWith(name: otherMember.user!.fullName);
        }).toList();

        conversations = loadedConversations;
        emit(ConversationsState.loaded(List.from(conversations!)));

        // Join rooms and listen for new messages
        _listenToMessages();
      },
      failure: (error) {
        emit(ConversationsState.error(error.message!));
      },
    );
  }

  /// Private: Listen to new messages via socket
  void _listenToMessages() async {
    if (_userId == null || conversations == null) return;

    // Join all conversation rooms
    for (var convo in conversations!) {
      _socketService.joinConversation(convo.id, _userId!);
    }

    // Listen for new messages
    // _socketService.on("newMessage", (data) {
    //   final conversationId = data['conversationId'];
    //   final senderId = data['senderId'];
    //   final content = data['content'];
    //
    //   if (conversations == null) return;
    //
    //   final index = conversations!.indexWhere((c) => c.id == conversationId);
    //   if (index != -1) {
    //     final convo = conversations![index];
    //
    //     // Move conversation to top
    //     final updatedConvo = convo.copyWith(newMessages: true);
    //     conversations!.removeAt(index);
    //     conversations!.insert(0, updatedConvo);
    //
    //     emit(ConversationsState.loaded(List.from(conversations!)));
    //   }
    // });
    _newMessageHandler = (data) {
      final conversationId = data['conversationId'];
      final senderId = data['senderId'];
      final content = data['content'];

      if (conversations == null) return;

      final index = conversations!.indexWhere((c) => c.id == conversationId);
      if (index != -1) {
        final convo = conversations![index];

        // Move conversation to top and mark as new
        final updatedConvo = convo.copyWith(newMessages: true);
        conversations!.removeAt(index);
        conversations!.insert(0, updatedConvo);

        emit(ConversationsState.loaded(List.from(conversations!)));
      }
    };

    // Add the listener
    _socketService.on("newMessage", _newMessageHandler!);
  }

  void markConversationAsRead(String conversationId) {
    if (conversations == null) return;

    final index = conversations!.indexWhere((c) => c.id == conversationId);
    if (index != -1) {
      final convo = conversations![index];

      // Only update if it was marked as new
      if (convo.newMessages == true) {
        final updatedConvo = convo.copyWith(newMessages: false);
        conversations![index] = updatedConvo;

        emit(ConversationsState.loaded(List.from(conversations!)));
      }
    }
  }

  /// Optional: Refresh conversations manually
  void refreshConversations() async {
    conversations = null;
    loadConversations();
  }

  @override
  Future<void> close() {
    // Leave all rooms when cubit is closed
    if (_userId != null && conversations != null) {
      for (var convo in conversations!) {
        _socketService.leaveConversation(convo.id, _userId!);
      }
    }

    // Remove only this cubit's handler
    if (_newMessageHandler != null) {
      _socketService.off("newMessage", _newMessageHandler);
      _newMessageHandler = null;
    }
    return super.close();
  }
}
