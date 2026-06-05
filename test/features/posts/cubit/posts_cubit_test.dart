import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_web_training/common/cubit/paginated_list_state.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/posts/cubit/posts_cubit.dart';
import 'package:flutter_web_training/features/posts/models/post.dart';
import 'package:flutter_web_training/features/posts/repositories/posts_repository.dart';
import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

class FakePostsRepository implements PostsRepository {
  FakePostsRepository(this.result);

  final PaginatedResult<Post> result;

  int callCount = 0;

  @override
  Future<PaginatedResult<Post>> getPosts({int page = 0, int limit = 20}) async {
    callCount++;
    return result;
  }

  @override
  Future<Post> getPostDetail(String id) {
    throw UnimplementedError();
  }
}

void main() {
  final owner = User(
    id: '1',
    title: 'mr',
    firstName: 'John',
    lastName: 'Doe',
    picture: 'https://example.com/pic.jpg',
  );

  final post = Post(
    id: 'p1',
    image: 'https://example.com/1.jpg',
    likes: 5,
    tags: const ['dog'],
    text: 'First post',
    publishDate: '2020-05-24T14:53:17.598Z',
    owner: owner,
  );

  final result = PaginatedResult(
    items: [post],
    total: 40,
    page: 0,
    limit: 20,
  );

  blocTest<PostsCubit, PaginatedListState<Post>>(
    'load fetches the first page',
    build: () => PostsCubit(postsRepository: FakePostsRepository(result)),
    act: (cubit) => cubit.load(),
    expect: () => [
      const PaginatedListState<Post>(status: PaginatedStatus.loading),
      PaginatedListState<Post>(
        status: PaginatedStatus.success,
        items: [post],
        total: 40,
        limit: 20,
      ),
    ],
  );
}
