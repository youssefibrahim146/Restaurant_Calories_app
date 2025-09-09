import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String email;
  final String fullName;

  User({required this.id, required this.email, required this.fullName});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}