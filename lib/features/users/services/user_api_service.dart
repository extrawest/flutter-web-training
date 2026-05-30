import '../../../common/models/paginated_result.dart';
import '../../../common/services/services.dart';
import '../../../network/api_client.dart';
import '../models/user.dart';
import '../models/user_detail.dart';
import '../models/user_post.dart';

abstract class UsersApiService {
  Future<PaginatedResult<User>> fetchUsers({int page = 0, int limit = 20});
  Future<UserDetail> fetchUserDetail(String id);
  Future<List<UserPost>> fetchUserPosts(String id);
}

class UsersApiServiceImpl implements UsersApiService {
  final ApiClient _apiClient;
  UsersApiServiceImpl(this._apiClient);

  @override
  Future<PaginatedResult<User>> fetchUsers({
    int page = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        '/user',
        params: {'page': '$page', 'limit': '$limit'},
      );
      return PaginatedResult.fromJson(
        response as Map<String, dynamic>,
        User.fromJson,
      );
    } catch (e) {
      log.severe('fetchUsers error: $e');
      rethrow;
    }
  }

  @override
  Future<UserDetail> fetchUserDetail(String id) async {
    try {
      final response = await _apiClient.get('/user/$id');
      return UserDetail.fromJson(response);
    } catch (e) {
      log.severe('fetchUserDetail error: $e');
      rethrow;
    }
  }

  @override
  Future<List<UserPost>> fetchUserPosts(String id) async {
    try {
      final response = await _apiClient.get('/user/$id/post');
      final data = response['data'] as List<dynamic>;
      return data
          .map((json) => UserPost.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      log.severe('fetchUserPosts error: $e');
      rethrow;
    }
  }
}
