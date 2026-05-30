import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/post.dart';
import '../repositories/posts_repository.dart';

part 'post_detail_state.dart';

class PostDetailCubit extends Cubit<PostDetailState> {
  PostDetailCubit({required this.postsRepository}) : super(const PostDetailState());

  final PostsRepository postsRepository;

  Future<void> fetchPostDetail(String postId) async {
    emit(state.copyWith(status: PostDetailStatus.loading));

    try {
      final post = await postsRepository.getPostDetail(postId);
      emit(state.copyWith(status: PostDetailStatus.success, post: post));
    } catch (e, st) {
      log.severe('PostDetailCubit.fetchPostDetail', e, st);
      await SentryService.captureException(
        e,
        st,
        method: 'PostDetailCubit.fetchPostDetail',
      );
      emit(
        state.copyWith(
          status: PostDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
