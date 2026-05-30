part of 'post_comments_cubit.dart';

enum PostCommentsStatus { initial, loading, success, failure }

class PostCommentsState extends Equatable {
  final PostCommentsStatus status;
  final List<Comment> comments;
  final int currentPage;
  final int total;
  final int limit;
  final String? errorMessage;

  const PostCommentsState({
    this.status = PostCommentsStatus.initial,
    this.comments = const <Comment>[],
    this.currentPage = 0,
    this.total = 0,
    this.limit = 20,
    this.errorMessage,
  });

  PostCommentsState copyWith({
    PostCommentsStatus? status,
    List<Comment>? comments,
    int? currentPage,
    int? total,
    int? limit,
    String? errorMessage,
  }) {
    return PostCommentsState(
      status: status ?? this.status,
      comments: comments ?? this.comments,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      limit: limit ?? this.limit,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, comments, currentPage, total, limit, errorMessage];
}
