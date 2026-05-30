import '../../../common/models/paginated_result.dart';
import '../../../common/services/services.dart';
import '../../../network/api_client.dart';
import '../models/comment.dart';
import '../models/post.dart';

const int defaultPostsLimit = 20;
const String postsPath = '/post';

abstract class PostsApiService {
  Future<PaginatedResult<Post>> fetchPosts({int page = 0, int limit = defaultPostsLimit});

  Future<Post> fetchPostDetail(String id);

  Future<PaginatedResult<Comment>> fetchPostComments(
    String postId, {
    int page = 0,
    int limit = defaultPostsLimit,
  });
}

class PostsApiServiceImpl implements PostsApiService {
  PostsApiServiceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<PaginatedResult<Post>> fetchPosts({
    int page = 0,
    int limit = defaultPostsLimit,
  }) async {
    try {
      final response = await _apiClient.get(
        postsPath,
        params: {'page': '$page', 'limit': '$limit'},
      );
      return PaginatedResult.fromJson(
        response as Map<String, dynamic>,
        Post.fromJson,
      );
    } catch (e) {
      log.severe('fetchPosts error: $e');
      rethrow;
    }
  }

  @override
  Future<Post> fetchPostDetail(String id) async {
    try {
      final response = await _apiClient.get('$postsPath/$id');
      return Post.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      log.severe('fetchPostDetail error: $e');
      rethrow;
    }
  }

  @override
  Future<PaginatedResult<Comment>> fetchPostComments(
    String postId, {
    int page = 0,
    int limit = defaultPostsLimit,
  }) async {
    try {
      final response = await _apiClient.get(
        '$postsPath/$postId/comment',
        params: {'page': '$page', 'limit': '$limit'},
      );
      return PaginatedResult.fromJson(
        response as Map<String, dynamic>,
        Comment.fromJson,
      );
    } catch (e) {
      log.severe('fetchPostComments error: $e');
      rethrow;
    }
  }
}
