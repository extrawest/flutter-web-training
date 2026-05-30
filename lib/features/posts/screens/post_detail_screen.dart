import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_post_feed_skeleton.dart';
import 'package:flutter_web_training/features/users/widgets/user_post_card.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/post_detail_cubit.dart';
import '../models/post.dart';
import '../repositories/posts_repository.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({super.key, required this.postId});

  final String postId;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostDetailCubit(
        postsRepository: context.read<PostsRepository>(),
      )..fetchPostDetail(postId),
      child: BlocBuilder<PostDetailCubit, PostDetailState>(
        builder: (context, state) {
          return Scaffold(
            appBar: SubpageAppBar(title: _appBarTitle(state)),
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  String _appBarTitle(PostDetailState state) {
    if (state.status == PostDetailStatus.success && state.post != null) {
      final text = state.post!.text;
      return text.length > 40 ? '${text.substring(0, 40)}…' : text;
    }
    return LocaleKeys.posts_post.tr();
  }

  Widget _buildBody(BuildContext context, PostDetailState state) {
    if (state.status == PostDetailStatus.loading) {
      return LayoutBuilder(
        builder: (context, constraints) {
          return UserPostFeedSkeleton(
            horizontalPadding: _horizontalPadding(constraints.maxWidth),
          );
        },
      );
    }

    if (state.status == PostDetailStatus.failure) {
      return Center(
        child: Text(LocaleKeys.common_error.tr(args: [state.errorMessage ?? ''])),
      );
    }

    if (state.status == PostDetailStatus.success && state.post != null) {
      final post = state.post!;

      return LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = _horizontalPadding(constraints.maxWidth);

          return ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              16,
              horizontalPadding,
              24,
            ),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              UserPostCard(
                post: post.asUserPost,
                author: post.owner,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.push('/post/$postId/comments'),
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                label: Text(LocaleKeys.posts_view_comments.tr()),
              ),
            ],
          );
        },
      );
    }

    return const SizedBox.shrink();
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
