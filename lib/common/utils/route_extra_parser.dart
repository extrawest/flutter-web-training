import 'package:flutter_web_training/features/comments/models/comment.dart';
import 'package:flutter_web_training/features/posts/models/post.dart';

T? routeExtraAs<T>(Object? extra, T Function(Map<String, dynamic> json) fromJson) {
  if (extra == null) {
    return null;
  }
  if (extra is T) {
    return extra as T;
  }
  if (extra is Map<String, dynamic>) {
    return fromJson(extra);
  }
  if (extra is Map) {
    return fromJson(Map<String, dynamic>.from(extra));
  }
  return null;
}

Post? postFromRouteExtra(Object? extra) =>
    routeExtraAs(extra, Post.fromJson);

Comment? commentFromRouteExtra(Object? extra) =>
    routeExtraAs(extra, Comment.fromJson);
