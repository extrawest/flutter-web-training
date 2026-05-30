import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';
import 'package:flutter_web_training/features/posts/posts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'posts_bloc_test.mocks.dart';

@GenerateMocks([
  PostsRepository,
  Post,
])
void main() {
  final postsRepository = MockPostsRepository();
  final post1 = MockPost();
  final post2 = MockPost();
  final exception = Exception('Test');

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

  group('$PostBloc test', () {
    blocTest<PostBloc, PostsState>(
      '''
      WHEN $PostsFetchPageEvent is added for page 0
      THEN posts are fetched
      AND proper state is emitted''',
      setUp: () {
        when(postsRepository.fetchPosts(page: 0)).thenAnswer(
          (_) => Future.value(pageResult(items: [post1])),
        );
      },
      build: () => PostBloc(postsRepository: postsRepository),
      verify: (_) => verify(postsRepository.fetchPosts(page: 0)).called(1),
      act: (bloc) => bloc.add(const PostsFetchPageEvent(0)),
      expect: () => [
        const PostsState(status: PostsStatus.loading, currentPage: 0),
        PostsState(
          status: PostsStatus.success,
          posts: [post1],
          total: 40,
          limit: 20,
        ),
      ],
    );

    blocTest<PostBloc, PostsState>(
      '''
      WHEN $PostsFetchPageEvent is added for next page
      THEN posts are replaced with the new page''',
      setUp: () {
        when(postsRepository.fetchPosts(page: 1)).thenAnswer(
          (_) => Future.value(
            pageResult(items: [post2], page: 1, total: 40),
          ),
        );
      },
      build: () => PostBloc(postsRepository: postsRepository),
      seed: () => PostsState(
        status: PostsStatus.success,
        posts: [post1],
        currentPage: 0,
        total: 40,
        limit: 20,
      ),
      verify: (_) => verify(postsRepository.fetchPosts(page: 1)).called(1),
      act: (bloc) => bloc.add(const PostsFetchPageEvent(1)),
      expect: () => [
        PostsState(
          status: PostsStatus.loading,
          posts: [post1],
          currentPage: 1,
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
  });

  blocTest<PostBloc, PostsState>(
    '''
    WHEN $PostsFetchPageEvent is added
      AND exception is thrown
      THEN proper state is emitted''',
    setUp: () {
      when(postsRepository.fetchPosts(page: 0)).thenThrow(exception);
    },
    build: () => PostBloc(postsRepository: postsRepository),
    verify: (_) => verify(postsRepository.fetchPosts(page: 0)).called(1),
    act: (bloc) => bloc.add(const PostsFetchPageEvent(0)),
    expect: () => [
      const PostsState(status: PostsStatus.loading, currentPage: 0),
      PostsState(
        errorMessage: exception.toString(),
        status: PostsStatus.failure,
      ),
    ],
  );
}
