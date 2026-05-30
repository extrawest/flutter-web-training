import '../../../common/models/paginated_result.dart';
import '../models/user.dart';
import '../models/user_detail.dart';
import '../models/user_post.dart';
import '../services/user_api_service.dart';

abstract class UsersRepository {
  Future<PaginatedResult<User>> getUsers({int page = 0, int limit = 20});
  Future<UserDetail> getUserDetail(String id);
  Future<List<UserPost>> getUserPosts(String id);
}

class UsersRepositoryImpl implements UsersRepository {
  final UsersApiService usersApiService;

  UsersRepositoryImpl({required this.usersApiService});

  @override
  Future<PaginatedResult<User>> getUsers({int page = 0, int limit = 20}) =>
      usersApiService.fetchUsers(page: page, limit: limit);

  @override
  Future<UserDetail> getUserDetail(String id) =>
      usersApiService.fetchUserDetail(id);

  @override
  Future<List<UserPost>> getUserPosts(String id) =>
      usersApiService.fetchUserPosts(id);
}
