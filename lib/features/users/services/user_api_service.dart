import '../../../network/api_client.dart';
import '../models/user.dart';
import '../models/user_detail.dart';
import '../models/user_post.dart';

abstract class UsersApiService {
  Future<List<User>> fetchUsers({int limit = 20});
  Future<UserDetail> fetchUserDetail(String id);
  Future<List<UserPost>> fetchUserPosts(String id);
}

class UsersApiServiceImpl implements UsersApiService {
  final ApiClient _apiClient;
  UsersApiServiceImpl(this._apiClient);

  @override
  Future<List<User>> fetchUsers({int limit = 20}) async {
    try {
      final response = await _apiClient.get('/user', params: {'limit': '$limit'});
      final data = response['data'] as List<dynamic>;
      return data
          .map((json) => User.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserDetail> fetchUserDetail(String id) async {
    final response = await _apiClient.get('/user/$id');
    return UserDetail.fromJson(response);
  }

  @override
  Future<List<UserPost>> fetchUserPosts(String id) async {
    final response = await _apiClient.get('/user/$id/post');
    final data = response['data'] as List<dynamic>;
    return data
        .map((json) => UserPost.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
