part of 'user_posts_cubit.dart';

enum UserPostsStatus { initial, loading, success, failure }

class UserPostsState extends Equatable {
  final UserPostsStatus status;
  final List<UserPost> posts;
  final String? errorMessage;

  const UserPostsState({
    this.status = UserPostsStatus.initial,
    this.posts = const <UserPost>[],
    this.errorMessage,
  });

  UserPostsState copyWith({
    UserPostsStatus? status,
    List<UserPost>? posts,
    String? errorMessage,
  }) {
    return UserPostsState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, posts, errorMessage];
}
