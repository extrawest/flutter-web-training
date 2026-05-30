// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Post _$PostFromJson(Map<String, dynamic> json) => _Post(
  id: json['id'] as String,
  image: json['image'] as String,
  likes: (json['likes'] as num).toInt(),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  text: json['text'] as String,
  publishDate: json['publishDate'] as String,
  updatedDate: json['updatedDate'] as String?,
  owner: User.fromJson(json['owner'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostToJson(_Post instance) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'likes': instance.likes,
  'tags': instance.tags,
  'text': instance.text,
  'publishDate': instance.publishDate,
  'updatedDate': instance.updatedDate,
  'owner': instance.owner,
};
