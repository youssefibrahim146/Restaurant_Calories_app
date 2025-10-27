import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String? email;
  final String fullName;
  @JsonKey(includeToJson: true, includeFromJson: false)
  final String? requestId;
  @JsonKey(includeToJson: false, includeFromJson: false)
  final bool sent;

  User({required this.id, this.email, required this.fullName, this.requestId, this.sent = false});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  User copyWith({String? id, String? email, String? fullName, String? requestId, bool? sent}) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      requestId: requestId ?? this.requestId,
      sent: sent ?? this.sent,
    );
  }
}
