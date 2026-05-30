part of 'posts_cubit.dart';

enum PostsStatus { initial, loading, success, failure }

class PostsState extends Equatable {
  final PostsStatus status;
  final List<Post> posts;
  final int currentPage;
  final int total;
  final int limit;
  final String? errorMessage;

  const PostsState({
    this.status = PostsStatus.initial,
    this.posts = const <Post>[],
    this.currentPage = 0,
    this.total = 0,
    this.limit = 20,
    this.errorMessage,
  });

  bool get hasNext => (currentPage + 1) * limit < total;

  bool get hasPrevious => currentPage > 0;

  PostsState copyWith({
    PostsStatus? status,
    List<Post>? posts,
    int? currentPage,
    int? total,
    int? limit,
    String? errorMessage,
  }) {
    return PostsState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      limit: limit ?? this.limit,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, posts, currentPage, total, limit, errorMessage];
}
