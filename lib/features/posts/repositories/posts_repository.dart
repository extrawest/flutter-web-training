import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/posts/models/post.dart';

import '../services/posts_api_service.dart';

abstract class PostsRepository {
  Future<PaginatedResult<Post>> getPosts({int page = 0, int limit = 20});

  Future<Post> getPostDetail(String id);
}

class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl({required this.postsApiService});

  final PostsApiService postsApiService;

  @override
  Future<PaginatedResult<Post>> getPosts({int page = 0, int limit = 20}) =>
      postsApiService.fetchPosts(page: page, limit: limit);

  @override
  Future<Post> getPostDetail(String id) => postsApiService.fetchPostDetail(id);
}
