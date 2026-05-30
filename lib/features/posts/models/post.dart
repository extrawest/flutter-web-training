import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_web_training/features/users/models/user_post.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'post.freezed.dart';
part 'post.g.dart';

@freezed
abstract class Post with _$Post {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory Post({
    required String id,
    required String image,
    required int likes,
    required List<String> tags,
    required String text,
    required String publishDate,
    String? updatedDate,
    required User owner,
  }) = _Post;

  factory Post.fromJson(Map<String, dynamic> json) => Post(
        id: json['id']?.toString() ?? '',
        image: json['image'] as String? ?? '',
        likes: (json['likes'] as num?)?.toInt() ?? 0,
        tags: (json['tags'] as List<dynamic>?)
                ?.map((tag) => tag.toString())
                .toList() ??
            const [],
        text: json['text'] as String? ?? '',
        publishDate: json['publishDate'] as String? ?? '',
        updatedDate: json['updatedDate'] as String?,
        owner: User.fromJson(json['owner'] as Map<String, dynamic>? ?? {}),
      );
}

extension PostX on Post {
  UserPost get asUserPost => UserPost(
        id: id,
        image: image,
        likes: likes,
        tags: tags,
        text: text,
        publishDate: publishDate,
      );
}
