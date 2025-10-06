import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

part 'get_converstaion_by_users_response.g.dart';

@JsonSerializable()
class GetConversationByUsersResponse {
  final String status;
  @JsonKey(name: 'data')
  final Conversation? conversation;

  GetConversationByUsersResponse({required this.status, required this.conversation});

  factory GetConversationByUsersResponse.fromJson(Map<String, dynamic> json) =>
      _$GetConversationByUsersResponseFromJson(json);
}
