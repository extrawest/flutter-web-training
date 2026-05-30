import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/post.dart';
import '../repositories/posts_repository.dart';

part 'posts_event.dart';

part 'posts_state.dart';

class PostBloc extends Bloc<PostsEvent, PostsState> {
  PostBloc({required this.postsRepository}) : super(const PostsState()) {
    on<PostsFetchPageEvent>(_onPostsPageFetched);
  }

  final PostsRepository postsRepository;

  Future<void> _onPostsPageFetched(
    PostsFetchPageEvent event,
    Emitter<PostsState> emit,
  ) async {
    emit(state.copyWith(status: PostsStatus.loading, currentPage: event.page));

    try {
      final result = await postsRepository.fetchPosts(page: event.page);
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
      await SentryService.captureException(
        e,
        st,
        method: 'PostBloc._onPostsPageFetched',
      );
      emit(
        state.copyWith(
          status: PostsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
