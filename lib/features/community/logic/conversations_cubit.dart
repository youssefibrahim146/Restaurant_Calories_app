import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_request.dart';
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

        _listenToMessages();
      },
      failure: (error) {
        emit(ConversationsState.error(error.message!));
      },
    );
  }

  Future<void> refreshConversations() async {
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

        _listenToMessages();
      },
      failure: (error) {
        emit(ConversationsState.error(error.message!));
      },
    );
  }

  void getConversationOrCreateIt(String userId, String name) async {
    emit(const ConversationsState.conversationLoading());

    // Ensure _userId is loaded before proceeding
    _userId ??= await _userCubit.getUserId();

    final result = await _repo.getConversationByUsers(userId);
    result.when(
      success: (response) async {
        final convo = response.conversation!.copyWith(name: name);

        await _joinConversationIfNeeded(convo);

        conversations ??= [];
        if (!conversations!.any((c) => c.id == convo.id)) {
          conversations!.insert(0, convo);
        }

        // Setup listener if not already setup
        _ensureListenerIsActive();

        emit(ConversationsState.conversationFoundOrCreated(convo));
        emit(ConversationsState.loaded(List.from(conversations!)));
      },
      failure: (error) async {
        if (error.statusCode == 404 || error.message == "Conversation not found") {
          final startConversation = await _repo.startConversation(
            StartConversationRequest(friendId: userId),
          );

          startConversation.when(
            success: (data) async {
              final convo = data.data!.copyWith(name: name);

              await _joinConversationIfNeeded(convo);

              conversations ??= [];
              conversations!.insert(0, convo);

              // Setup listener if not already setup
              _ensureListenerIsActive();

              emit(ConversationsState.conversationFoundOrCreated(convo));
              emit(ConversationsState.loaded(List.from(conversations!)));
            },
            failure: (error) {
              emit(ConversationsState.error(error.message!));
            },
          );
        } else {
          emit(ConversationsState.error(error.message!));
        }
      },
    );
  }

  Future<void> _joinConversationIfNeeded(Conversation convo) async {
    // Ensure _userId is available before joining
    _userId ??= await _userCubit.getUserId();

    if (_userId == null) {
      print("⚠️ Cannot join conversation: userId is null");
      return;
    }

    print("🟢 ConversationsCubit: Joining conversation ${convo.id}");
    _socketService.joinConversation(convo.id, _userId!);

    // Wait for socket to process the join
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _ensureListenerIsActive() async {
    // Ensure _userId is available
    _userId ??= await _userCubit.getUserId();

    if (_userId == null) {
      print("⚠️ Cannot setup listener: userId is null");
      return;
    }

    // If listener already exists, don't create a new one
    if (_newMessageHandler != null) {
      print("✅ Listener already active");
      return;
    }

    print("🎧 Setting up newMessage listener");

    _newMessageHandler = (data) {
      print("📨 ConversationsCubit received newMessage: $data");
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
      } else {
        // NEW: Handle messages for conversations not yet in the list
        print("⚠️ Received message for conversation not in list: $conversationId");
        // This can happen if a message arrives before the conversation is added to the list
        // We'll just ignore it as the conversation will be loaded/created soon
      }
    };

    // Add the listener
    _socketService.on("newMessage", _newMessageHandler!);
  }

  void _listenToMessages() async {
    // Ensure _userId is available
    _userId ??= await _userCubit.getUserId();

    if (_userId == null || conversations == null) {
      print("⚠️ Cannot listen to messages: userId=${_userId}, conversations=${conversations}");
      return;
    }

    // Join all conversation rooms
    for (var convo in conversations!) {
      print("🟢 ConversationsCubit: Joining conversation ${convo.id} in _listenToMessages");
      _socketService.joinConversation(convo.id, _userId!);
    }

    // Setup the listener if not already active
    _ensureListenerIsActive();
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

  void clearConversations() {
    conversations = null;
    emit(ConversationsState.initial());
  }
}