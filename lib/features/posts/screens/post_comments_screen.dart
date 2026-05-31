import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/post_comments_skeleton.dart';
import 'package:flutter_web_training/features/comments/repositories/comments_repository.dart';
import 'package:flutter_web_training/features/comments/widgets/comment_card.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/post_comments_cubit.dart';

class PostCommentsScreen extends StatelessWidget {
  const PostCommentsScreen({super.key, required this.postId});

  final String postId;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCommentsCubit(
        commentsRepository: context.read<CommentsRepository>(),
      )..fetchComments(postId),
      child: BlocBuilder<PostCommentsCubit, PostCommentsState>(
        builder: (context, state) {
          return Scaffold(
            appBar: SubpageAppBar(title: LocaleKeys.posts_comments.tr()),
            body: LayoutBuilder(
              builder: (context, constraints) {
                return _buildBody(
                  context,
                  state,
                  _horizontalPadding(constraints.maxWidth),
                );
              },
            ),
            bottomNavigationBar: _buildPagination(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    PostCommentsState state,
    double horizontalPadding,
  ) {
    if (state.status == PostCommentsStatus.loading && state.comments.isEmpty) {
      return PostCommentsSkeleton(horizontalPadding: horizontalPadding);
    }

    if (state.status == PostCommentsStatus.failure) {
      return Center(
        child: Text(
          LocaleKeys.common_error.tr(args: [state.errorMessage ?? '']),
        ),
      );
    }

    if (state.status == PostCommentsStatus.success ||
        (state.status == PostCommentsStatus.loading && state.comments.isNotEmpty)) {
      if (state.comments.isEmpty) {
        return Center(child: Text(LocaleKeys.posts_no_comments.tr()));
      }

      if (state.status == PostCommentsStatus.loading) {
        return PostCommentsSkeleton(horizontalPadding: horizontalPadding);
      }

      return ListView.builder(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          16,
          horizontalPadding,
          16,
        ),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: state.comments.length,
        itemBuilder: (context, index) {
          return CommentCard(
            comment: state.comments[index],
            onTap: () => context.push(
              '/comment/${state.comments[index].id}',
              extra: state.comments[index],
            ),
          );
        },
      );
    }

    return const SizedBox.shrink();
  }

  Widget? _buildPagination(BuildContext context, PostCommentsState state) {
    final showPagination = (state.status == PostCommentsStatus.success ||
            (state.status == PostCommentsStatus.loading && state.comments.isNotEmpty)) &&
        state.total > 0;

    if (!showPagination) {
      return null;
    }

    final colorScheme = Theme.of(context).colorScheme;

    return ColoredBox(
      color: colorScheme.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colorScheme.outline.withValues(alpha: 0.35)),
          ),
        ),
        child: PaginationBar(
          currentPage: state.currentPage,
          totalItems: state.total,
          pageSize: state.limit,
          itemsOnPage: state.comments.length,
          itemLabel: LocaleKeys.posts_comments_count.tr(),
          onPageSelected: (page) =>
              context.read<PostCommentsCubit>().goToPage(postId, page),
        ),
      ),
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
