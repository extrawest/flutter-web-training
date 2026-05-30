import '../../../common/models/paginated_result.dart';
import '../../../common/services/services.dart';
import '../../../network/api_client.dart';
import '../models/post.dart';

const int defaultPostsLimit = 20;
const String postsPath = '/post';

abstract class PostsApiService {
  PostsApiService();

  Future<PaginatedResult<Post>> fetchPosts({int page = 0, int limit = defaultPostsLimit});
}

class PostsApiServiceImpl implements PostsApiService {
  final ApiClient _apiClient;

  PostsApiServiceImpl(this._apiClient);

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
        _postFromApiJson,
      );
    } catch (e) {
      log.severe('_fetchPosts error: $e');
      rethrow;
    }
  }
}

Post _postFromApiJson(Map<String, dynamic> json) {
  final map = Map<String, dynamic>.from(json);
  if (!map.containsKey('title') && map['text'] is String) {
    final text = map['text'] as String;
    map['title'] = text.length > 60 ? '${text.substring(0, 60)}…' : text;
    map['body'] = text;
  }
  return Post.fromJson(map);
}
