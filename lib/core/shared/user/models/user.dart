import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String? email;
  final String fullName;
  @JsonKey(includeToJson: true, includeFromJson: false)
  final String? requestId;

  User({required this.id, this.email, required this.fullName, this.requestId});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
