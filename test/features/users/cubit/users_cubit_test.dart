import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_web_training/common/cubit/paginated_list_state.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/users/cubit/users_cubit.dart';
import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_web_training/features/users/models/user_detail.dart';
import 'package:flutter_web_training/features/users/models/user_post.dart';
import 'package:flutter_web_training/features/users/repositories/users_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeUsersRepository implements UsersRepository {
  FakeUsersRepository(this.result);

  final PaginatedResult<User> result;

  @override
  Future<PaginatedResult<User>> getUsers({int page = 0, int limit = 20}) async {
    return result;
  }

  @override
  Future<UserDetail> getUserDetail(String id) {
    throw UnimplementedError();
  }

  @override
  Future<List<UserPost>> getUserPosts(String id) {
    throw UnimplementedError();
  }
}

void main() {
  final user = User(
    id: '1',
    title: 'mr',
    firstName: 'John',
    lastName: 'Doe',
    picture: 'https://example.com/pic.jpg',
  );

  final result = PaginatedResult(
    items: [user],
    total: 40,
    page: 0,
    limit: 20,
  );

  blocTest<UsersCubit, PaginatedListState<User>>(
    'load fetches the first page',
    build: () => UsersCubit(usersRepository: FakeUsersRepository(result)),
    act: (cubit) => cubit.load(),
    expect: () => [
      const PaginatedListState<User>(status: PaginatedStatus.loading),
      PaginatedListState<User>(
        status: PaginatedStatus.success,
        items: [user],
        total: 40,
        limit: 20,
      ),
    ],
  );
}
