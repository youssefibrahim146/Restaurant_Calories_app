import 'package:restaurant_calorie/core/networking/api_constants.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket _socket;

  // Connect to server
  void connect(String token) {
    _socket = IO.io(
      ApiConstants.socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableReconnection()
          .setReconnectionAttempts(5)
          .setReconnectionDelay(2000)
          .disableAutoConnect()
          .setQuery({'token': token})
          .build(),
    );

    _socket.connect();

    _socket.onConnect((_) {
      print("✅ Connected to socket");
    });

    _socket.onDisconnect((_) {
      print("❌ Disconnected from socket");
    });

    _socket.onError((err) {
      print("⚠️ Socket error: $err");
    });

    // Default listeners (optional)
    _socket.on("newMessage", (data) {
      print("💬 New message: $data");
    });

    _socket.on("typing", (data) {
      print("✍️ User ${data['userId']} typing in conversation ${data['conversationId']}");
    });
  }

  /// Generic function to listen to any socket event
  void on(String event, Function(dynamic) callback) {
    _socket.on(event, callback);
  }

  void off(String event, [void Function(dynamic)? callback]) {
    if (callback != null) {
      _socket.off(event, callback);
    } else {
      _socket.off(event);
    }
  }

  // Join a conversation (room)
  void joinConversation(String conversationId, String userId) {
    _socket.emit("joinConversation", {"conversationId": conversationId, "userId": userId});
  }

  // Leave a conversation (room)
  void leaveConversation(String conversationId, String userId) {
    _socket.emit("leaveConversation", {"conversationId": conversationId, "userId": userId});
  }

  // Send typing event
  void typing(String conversationId, String userId) {
    _socket.emit("typing", {"conversationId": conversationId, "userId": userId});
  }

  // Inside SocketService
  void joinGroup(String groupId, String userId) {
    _socket.emit("joinGroup", {"groupId": groupId, "userId": userId});
  }

  void leaveGroup(String groupId, String userId) {
    _socket.emit("leaveGroup", {"groupId": groupId, "userId": userId});
  }

  // Disconnect socket
  void disconnect() {
    _socket.disconnect();
  }
}
