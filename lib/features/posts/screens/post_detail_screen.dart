import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/utils/route_extra_parser.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/skeleton/post_detail_skeleton.dart';
import 'package:flutter_web_training/features/users/widgets/user_post_card.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/post_detail_cubit.dart';
import '../models/post.dart';
import '../repositories/posts_repository.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({
    super.key,
    required this.postId,
    this.previewPost,
    this.embedded = false,
  });

  final String postId;

  final Post? previewPost;

  final bool embedded;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    final preview =
        previewPost ?? postFromRouteExtra(GoRouterState.of(context).extra);

    if (preview != null && preview.id == postId) {
      final content = _PostDetailContent(post: preview, postId: postId);
      if (embedded) {
        return content;
      }
      return Scaffold(
        appBar: SubpageAppBar(title: _appBarTitle(preview)),
        body: content,
      );
    }

    return BlocProvider(
      create: (context) => PostDetailCubit(
        postsRepository: context.read<PostsRepository>(),
      )..fetchPostDetail(postId),
      child: BlocBuilder<PostDetailCubit, PostDetailState>(
        builder: (context, state) {
          if (embedded) {
            return _buildBody(context, state);
          }
          return Scaffold(
            appBar: SubpageAppBar(title: _appBarTitleFromState(state)),
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  String _appBarTitle(Post post) {
    final text = post.text;
    return text.length > 40 ? '${text.substring(0, 40)}…' : text;
  }

  String _appBarTitleFromState(PostDetailState state) {
    if (state.status == PostDetailStatus.success && state.post != null) {
      return _appBarTitle(state.post!);
    }
    return LocaleKeys.posts_post.tr();
  }

  Widget _buildBody(BuildContext context, PostDetailState state) {
    if (state.status == PostDetailStatus.loading) {
      return const PostDetailSkeleton();
    }

    if (state.status == PostDetailStatus.failure) {
      return Center(
        child: Text(LocaleKeys.common_error.tr(args: [state.errorMessage ?? ''])),
      );
    }

    if (state.status == PostDetailStatus.success && state.post != null) {
      return _PostDetailContent(post: state.post!, postId: postId);
    }

    return const SizedBox.shrink();
  }
}

class _PostDetailContent extends StatelessWidget {
  const _PostDetailContent({
    required this.post,
    required this.postId,
  });

  final Post post;
  final String postId;

  @override
  Widget build(BuildContext context) {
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
              onPressed: () => context.push(
                '/post/$postId/comments',
                extra: post,
              ),
              icon: const Icon(Icons.chat_bubble_outline_rounded),
              label: Text(LocaleKeys.posts_view_comments.tr()),
            ),
          ],
        );
      },
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - PostDetailScreen.maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
