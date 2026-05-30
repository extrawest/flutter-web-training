import '../../../common/models/paginated_result.dart';
import '../../../common/services/services.dart';
import '../../../network/api_client.dart';
import '../models/comment.dart';

const int defaultCommentsLimit = 20;
const String commentsPath = '/comment';

abstract class CommentsApiService {
  Future<PaginatedResult<Comment>> fetchComments({
    int page = 0,
    int limit = defaultCommentsLimit,
  });

  Future<PaginatedResult<Comment>> fetchPostComments(
    String postId, {
    int page = 0,
    int limit = defaultCommentsLimit,
  });
}

class CommentsApiServiceImpl implements CommentsApiService {
  CommentsApiServiceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<PaginatedResult<Comment>> fetchComments({
    int page = 0,
    int limit = defaultCommentsLimit,
  }) async {
    try {
      final response = await _apiClient.get(
        commentsPath,
        params: {'page': '$page', 'limit': '$limit'},
      );
      return PaginatedResult.fromJson(
        response as Map<String, dynamic>,
        Comment.fromJson,
      );
    } catch (e) {
      log.severe('fetchComments error: $e');
      rethrow;
    }
  }

  @override
  Future<PaginatedResult<Comment>> fetchPostComments(
    String postId, {
    int page = 0,
    int limit = defaultCommentsLimit,
  }) async {
    try {
      final response = await _apiClient.get(
        '/post/$postId/comment',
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
