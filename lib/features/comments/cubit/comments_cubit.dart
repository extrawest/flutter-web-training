import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/comment.dart';
import '../repositories/comments_repository.dart';

part 'comments_state.dart';

class CommentsCubit extends Cubit<CommentsState> {
  CommentsCubit({required this.commentsRepository}) : super(const CommentsState());

  final CommentsRepository commentsRepository;

  static const _pageSize = 20;

  Future<void> fetchComments({int page = 0}) async {
    emit(state.copyWith(status: CommentsStatus.loading));

    try {
      final result = await commentsRepository.getComments(
        page: page,
        limit: _pageSize,
      );
      emit(
        state.copyWith(
          status: CommentsStatus.success,
          comments: result.items,
          currentPage: result.page,
          total: result.total,
          limit: result.limit,
        ),
      );
    } catch (e, st) {
      log.severe('CommentsCubit.fetchComments', e, st);
      await SentryService.captureException(e, st, method: 'CommentsCubit.fetchComments');
      emit(
        state.copyWith(
          status: CommentsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void goToPage(int page) {
    if (page < 0 ||
        page == state.currentPage ||
        state.status == CommentsStatus.loading) {
      return;
    }
    final lastPage = _lastPageIndex;
    if (page > lastPage) {
      return;
    }
    fetchComments(page: page);
  }

  int get _lastPageIndex {
    if (state.limit <= 0 || state.total <= 0) {
      return 0;
    }
    return (state.total - 1) ~/ state.limit;
  }
}
