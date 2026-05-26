// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPost _$UserPostFromJson(Map<String, dynamic> json) => _UserPost(
  id: json['id'] as String,
  image: json['image'] as String,
  likes: (json['likes'] as num).toInt(),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  text: json['text'] as String,
  publishDate: json['publishDate'] as String,
);

Map<String, dynamic> _$UserPostToJson(_UserPost instance) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'likes': instance.likes,
  'tags': instance.tags,
  'text': instance.text,
  'publishDate': instance.publishDate,
};
