import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';
import 'package:flutter_web_training/features/comments/models/comment.dart';
import 'package:flutter_web_training/features/comments/repositories/comments_repository.dart';

part 'post_comments_state.dart';

class PostCommentsCubit extends Cubit<PostCommentsState> {
  PostCommentsCubit({required this.commentsRepository})
      : super(const PostCommentsState());

  final CommentsRepository commentsRepository;

  static const _pageSize = 20;

  Future<void> fetchComments(String postId, {int page = 0}) async {
    emit(state.copyWith(status: PostCommentsStatus.loading));

    try {
      final result = await commentsRepository.getPostComments(
        postId,
        page: page,
        limit: _pageSize,
      );
      emit(
        state.copyWith(
          status: PostCommentsStatus.success,
          comments: result.items,
          currentPage: result.page,
          total: result.total,
          limit: result.limit,
        ),
      );
    } catch (e, st) {
      log.severe('PostCommentsCubit.fetchComments', e, st);
      await SentryService.captureException(
        e,
        st,
        method: 'PostCommentsCubit.fetchComments',
      );
      emit(
        state.copyWith(
          status: PostCommentsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void goToPage(String postId, int page) {
    if (page < 0 ||
        page == state.currentPage ||
        state.status == PostCommentsStatus.loading) {
      return;
    }
    final lastPage = _lastPageIndex;
    if (page > lastPage) {
      return;
    }
    fetchComments(postId, page: page);
  }

  int get _lastPageIndex {
    if (state.limit <= 0 || state.total <= 0) {
      return 0;
    }
    return (state.total - 1) ~/ state.limit;
  }
}
