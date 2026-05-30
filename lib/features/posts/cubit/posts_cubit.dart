import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/post.dart';
import '../repositories/posts_repository.dart';

part 'posts_state.dart';

class PostsCubit extends Cubit<PostsState> {
  PostsCubit({required this.postsRepository}) : super(const PostsState());

  final PostsRepository postsRepository;

  static const _pageSize = 20;

  Future<void> fetchPosts({int page = 0}) async {
    emit(state.copyWith(status: PostsStatus.loading));

    try {
      final result = await postsRepository.getPosts(
        page: page,
        limit: _pageSize,
      );
      emit(
        state.copyWith(
          status: PostsStatus.success,
          posts: result.items,
          currentPage: result.page,
          total: result.total,
          limit: result.limit,
        ),
      );
    } catch (e, st) {
      log.severe('PostsCubit.fetchPosts', e, st);
      await SentryService.captureException(e, st, method: 'PostsCubit.fetchPosts');
      emit(
        state.copyWith(
          status: PostsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void goToPage(int page) {
    if (page < 0 ||
        page == state.currentPage ||
        state.status == PostsStatus.loading) {
      return;
    }
    final lastPage = _lastPageIndex;
    if (page > lastPage) {
      return;
    }
    fetchPosts(page: page);
  }

  int get _lastPageIndex {
    if (state.limit <= 0 || state.total <= 0) {
      return 0;
    }
    return (state.total - 1) ~/ state.limit;
  }
}
