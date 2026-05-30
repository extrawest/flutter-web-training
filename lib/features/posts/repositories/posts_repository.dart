import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/posts/models/post.dart';

import '../services/services.dart';

abstract class PostsRepository {
  final PostsApiService postsApiService;

  PostsRepository(this.postsApiService);

  Future<PaginatedResult<Post>> fetchPosts({int page = 0, int limit = 20});
}

class PostsRepositoryImpl implements PostsRepository {
  @override
  final PostsApiService postsApiService;

  PostsRepositoryImpl({required this.postsApiService});

  @override
  Future<PaginatedResult<Post>> fetchPosts({int page = 0, int limit = 20}) =>
      postsApiService.fetchPosts(page: page, limit: limit);
}
