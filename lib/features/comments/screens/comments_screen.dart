import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/comments_list_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/comments_cubit.dart';
import '../repositories/comments_repository.dart';
import '../widgets/comment_list_card.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  static const _maxContentWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommentsCubit(
        commentsRepository: context.read<CommentsRepository>(),
      )..fetchComments(),
      child: BlocBuilder<CommentsCubit, CommentsState>(
        builder: (context, state) {
          final hasComments = state.comments.isNotEmpty;
          final isLoaded = state.status == CommentsStatus.success ||
              (state.status == CommentsStatus.loading && hasComments);

          return PaginatedPageScaffold(
            appBar: AppBar(
              title: Text(LocaleKeys.comments_feed.tr()),
            ),
            body: PaginatedListBody(
              showInitialLoading: state.status == CommentsStatus.loading && !hasComments,
              showRefreshLoading: state.status == CommentsStatus.loading && hasComments,
              isFailure: state.status == CommentsStatus.failure,
              errorMessage: state.errorMessage,
              loading: CommentsListSkeleton(
                horizontalPadding: paginatedHorizontalPadding(
                  MediaQuery.sizeOf(context).width,
                  maxContentWidth: _maxContentWidth,
                  minPadding: 24,
                ),
              ),
              content: isLoaded
                  ? PaginatedFeedScrollView(
                      maxContentWidth: _maxContentWidth,
                      minHorizontalPadding: 24,
                      pagination: paginatedBar(
                        total: state.total,
                        currentPage: state.currentPage,
                        limit: state.limit,
                        itemsOnPage: state.comments.length,
                        itemLabel: LocaleKeys.comments_comments_count.tr(),
                        onPageSelected: (page) =>
                            context.read<CommentsCubit>().goToPage(page),
                      ),
                      sliver: SliverList.separated(
                        itemCount: state.comments.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final comment = state.comments[index];
                          return CommentListCard(
                            comment: comment,
                            onTap: () => context.push(
                              '/comment/${comment.id}',
                              extra: comment,
                            ),
                          );
                        },
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }
}
