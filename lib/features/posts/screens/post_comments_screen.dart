import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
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

  static const _maxContentWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCommentsCubit(
        commentsRepository: context.read<CommentsRepository>(),
      )..fetchComments(postId),
      child: BlocBuilder<PostCommentsCubit, PostCommentsState>(
        builder: (context, state) {
          final hasComments = state.comments.isNotEmpty;
          final isLoaded = state.status == PostCommentsStatus.success ||
              (state.status == PostCommentsStatus.loading && hasComments);

          return PaginatedPageScaffold(
            appBar: SubpageAppBar(title: LocaleKeys.posts_comments.tr()),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final horizontalPadding = paginatedHorizontalPadding(
                  constraints.maxWidth,
                  maxContentWidth: _maxContentWidth,
                );

                return PaginatedListBody(
                  showInitialLoading:
                      state.status == PostCommentsStatus.loading && !hasComments,
                  showRefreshLoading:
                      state.status == PostCommentsStatus.loading && hasComments,
                  isFailure: state.status == PostCommentsStatus.failure,
                  errorMessage: state.errorMessage,
                  loading: PostCommentsSkeleton(horizontalPadding: horizontalPadding),
                  empty: isLoaded && state.comments.isEmpty
                      ? Center(child: Text(LocaleKeys.posts_no_comments.tr()))
                      : null,
                  content: isLoaded && state.comments.isNotEmpty
                      ? PaginatedFeedScrollView(
                          maxContentWidth: _maxContentWidth,
                          pagination: paginatedBar(
                            total: state.total,
                            currentPage: state.currentPage,
                            limit: state.limit,
                            itemsOnPage: state.comments.length,
                            itemLabel: LocaleKeys.posts_comments_count.tr(),
                            onPageSelected: (page) => context
                                .read<PostCommentsCubit>()
                                .goToPage(postId, page),
                          ),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final comment = state.comments[index];
                                return CommentCard(
                                  comment: comment,
                                  onTap: () => context.push(
                                    '/comment/${comment.id}',
                                    extra: comment,
                                  ),
                                );
                              },
                              childCount: state.comments.length,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
