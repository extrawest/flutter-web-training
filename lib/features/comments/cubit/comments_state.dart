part of 'comments_cubit.dart';

enum CommentsStatus { initial, loading, success, failure }

class CommentsState extends Equatable {
  final CommentsStatus status;
  final List<Comment> comments;
  final int currentPage;
  final int total;
  final int limit;
  final String? errorMessage;

  const CommentsState({
    this.status = CommentsStatus.initial,
    this.comments = const <Comment>[],
    this.currentPage = 0,
    this.total = 0,
    this.limit = 20,
    this.errorMessage,
  });

  CommentsState copyWith({
    CommentsStatus? status,
    List<Comment>? comments,
    int? currentPage,
    int? total,
    int? limit,
    String? errorMessage,
  }) {
    return CommentsState(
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
