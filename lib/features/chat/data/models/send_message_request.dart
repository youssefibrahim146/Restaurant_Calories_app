import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_message_request.g.dart';

@JsonSerializable()
class SendMessageRequest {
  final String content;

  SendMessageRequest({required this.content});

  Map<String, dynamic> toJson() => _$SendMessageRequestToJson(this);
}
