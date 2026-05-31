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
          return PaginatedPageScaffold(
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

      final pagination = _buildPaginationBar(context, state);

      return PaginatedScrollView(
        pagination: pagination,
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              16,
              horizontalPadding,
              16,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return CommentCard(
                    comment: state.comments[index],
                    onTap: () => context.push(
                      '/comment/${state.comments[index].id}',
                      extra: state.comments[index],
                    ),
                  );
                },
                childCount: state.comments.length,
              ),
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  PaginationBar? _buildPaginationBar(
    BuildContext context,
    PostCommentsState state,
  ) {
    final showPagination = (state.status == PostCommentsStatus.success ||
            (state.status == PostCommentsStatus.loading &&
                state.comments.isNotEmpty)) &&
        state.total > 0;

    if (!showPagination) {
      return null;
    }

    return PaginationBar(
      currentPage: state.currentPage,
      totalItems: state.total,
      pageSize: state.limit,
      itemsOnPage: state.comments.length,
      itemLabel: LocaleKeys.posts_comments_count.tr(),
      onPageSelected: (page) =>
          context.read<PostCommentsCubit>().goToPage(postId, page),
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
