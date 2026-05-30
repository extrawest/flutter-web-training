// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Comment _$CommentFromJson(Map<String, dynamic> json) => _Comment(
  id: json['id'] as String,
  message: json['message'] as String,
  owner: User.fromJson(json['owner'] as Map<String, dynamic>),
  post: json['post'] as String,
  publishDate: json['publishDate'] as String,
);

Map<String, dynamic> _$CommentToJson(_Comment instance) => <String, dynamic>{
  'id': instance.id,
  'message': instance.message,
  'owner': instance.owner,
  'post': instance.post,
  'publishDate': instance.publishDate,
};
