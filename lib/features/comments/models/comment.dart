import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment.freezed.dart';
part 'comment.g.dart';

@freezed
abstract class Comment with _$Comment {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory Comment({
    required String id,
    required String message,
    required User owner,
    required String post,
    required String publishDate,
  }) = _Comment;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: json['id']?.toString() ?? '',
        message: json['message'] as String? ?? '',
        owner: User.fromJson(json['owner'] as Map<String, dynamic>? ?? {}),
        post: json['post']?.toString() ?? '',
        publishDate: json['publishDate'] as String? ?? '',
      );
}
