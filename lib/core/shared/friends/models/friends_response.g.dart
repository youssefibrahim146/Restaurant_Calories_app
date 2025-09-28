// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FriendsResponse _$FriendsResponseFromJson(Map<String, dynamic> json) =>
    FriendsResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      friendRequests: (json['data'] as List<dynamic>?)
          ?.map((e) => FriendRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FriendsResponseToJson(FriendsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.friendRequests,
    };

FriendRequest _$FriendRequestFromJson(Map<String, dynamic> json) =>
    FriendRequest(
      id: json['id'] as String,
      requesterId: json['requesterId'] as String,
      addresseeId: json['addresseeId'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] as String,
      requester: User.fromJson(json['requester'] as Map<String, dynamic>),
      addressee: json['addressee'] == null
          ? null
          : User.fromJson(json['addressee'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FriendRequestToJson(FriendRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'requesterId': instance.requesterId,
      'addresseeId': instance.addresseeId,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'requester': instance.requester,
      'addressee': instance.addressee,
    };
