import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/comments/models/comment.dart';

import '../services/services.dart';

abstract class CommentsRepository {
  Future<PaginatedResult<Comment>> getComments({int page = 0, int limit = 20});

  Future<PaginatedResult<Comment>> getPostComments(
    String postId, {
    int page = 0,
    int limit = 20,
  });
}

class CommentsRepositoryImpl implements CommentsRepository {
  CommentsRepositoryImpl({required this.commentsApiService});

  final CommentsApiService commentsApiService;

  @override
  Future<PaginatedResult<Comment>> getComments({int page = 0, int limit = 20}) =>
      commentsApiService.fetchComments(page: page, limit: limit);

  @override
  Future<PaginatedResult<Comment>> getPostComments(
    String postId, {
    int page = 0,
    int limit = 20,
  }) =>
      commentsApiService.fetchPostComments(postId, page: page, limit: limit);
}
