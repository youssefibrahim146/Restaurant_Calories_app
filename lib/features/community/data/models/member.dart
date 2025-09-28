import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'member.g.dart';

@JsonSerializable()
class Member {
  final String id;
  final String? conversationId;
  final String? groupId;
  final String userId;
  final User? user;

  Member({required this.id, this.conversationId, this.groupId, required this.userId, this.user});

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
}
