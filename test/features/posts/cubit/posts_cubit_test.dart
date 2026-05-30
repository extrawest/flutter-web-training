import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/posts/posts.dart';
import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'posts_cubit_test.mocks.dart';

@GenerateMocks([PostsRepository])
void main() {
  final postsRepository = MockPostsRepository();
  final exception = Exception('Test');

  final owner = User(
    id: '1',
    title: 'mr',
    firstName: 'John',
    lastName: 'Doe',
    picture: 'https://example.com/pic.jpg',
  );

  final post1 = Post(
    id: 'p1',
    image: 'https://example.com/1.jpg',
    likes: 5,
    tags: const ['dog'],
    text: 'First post',
    publishDate: '2020-05-24T14:53:17.598Z',
    owner: owner,
  );

  final post2 = Post(
    id: 'p2',
    image: 'https://example.com/2.jpg',
    likes: 10,
    tags: const ['cat'],
    text: 'Second post',
    publishDate: '2020-05-23T14:53:17.598Z',
    owner: owner,
  );

  PaginatedResult<Post> pageResult({
    required List<Post> items,
    int page = 0,
    int total = 40,
    int limit = 20,
  }) {
    return PaginatedResult(
      items: items,
      total: total,
      page: page,
      limit: limit,
    );
  }

  group('$PostsCubit', () {
    blocTest<PostsCubit, PostsState>(
      'fetchPosts loads first page',
      setUp: () {
        when(postsRepository.getPosts(page: 0, limit: 20)).thenAnswer(
          (_) => Future.value(pageResult(items: [post1])),
        );
      },
      build: () => PostsCubit(postsRepository: postsRepository),
      act: (cubit) => cubit.fetchPosts(),
      verify: (_) => verify(postsRepository.getPosts(page: 0, limit: 20)).called(1),
      expect: () => [
        const PostsState(status: PostsStatus.loading),
        PostsState(
          status: PostsStatus.success,
          posts: [post1],
          total: 40,
          limit: 20,
        ),
      ],
    );

    blocTest<PostsCubit, PostsState>(
      'goToPage loads next page',
      setUp: () {
        when(postsRepository.getPosts(page: 1, limit: 20)).thenAnswer(
          (_) => Future.value(pageResult(items: [post2], page: 1, total: 40)),
        );
      },
      build: () => PostsCubit(postsRepository: postsRepository),
      seed: () => PostsState(
        status: PostsStatus.success,
        posts: [post1],
        currentPage: 0,
        total: 40,
        limit: 20,
      ),
      act: (cubit) => cubit.goToPage(1),
      verify: (_) => verify(postsRepository.getPosts(page: 1, limit: 20)).called(1),
      expect: () => [
        PostsState(
          status: PostsStatus.loading,
          posts: [post1],
          currentPage: 0,
          total: 40,
          limit: 20,
        ),
        PostsState(
          status: PostsStatus.success,
          posts: [post2],
          currentPage: 1,
          total: 40,
          limit: 20,
        ),
      ],
    );

    blocTest<PostsCubit, PostsState>(
      'fetchPosts emits failure on error',
      setUp: () {
        when(postsRepository.getPosts(page: 0, limit: 20)).thenThrow(exception);
      },
      build: () => PostsCubit(postsRepository: postsRepository),
      act: (cubit) => cubit.fetchPosts(),
      verify: (_) => verify(postsRepository.getPosts(page: 0, limit: 20)).called(1),
      expect: () => [
        const PostsState(status: PostsStatus.loading),
        PostsState(
          errorMessage: exception.toString(),
          status: PostsStatus.failure,
        ),
      ],
    );
  });
}
