import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/cubit/paginated_list_state.dart';
import 'package:flutter_web_training/common/widgets/master_detail_layout.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/comments_list_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/comments_cubit.dart';
import '../models/comment.dart';
import '../repositories/comments_repository.dart';
import '../widgets/comment_list_card.dart';
import 'comment_detail_screen.dart';

class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key});

  static const _maxContentWidth = 650.0;

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  Comment? _selected;

  void _onTap(BuildContext context, Comment comment, {required bool isWide}) {
    if (isWide) {
      setState(() => _selected = comment);
    } else {
      context.push('/comment/${comment.id}', extra: comment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommentsCubit(
        commentsRepository: context.read<CommentsRepository>(),
      )..load(),
      child: BlocBuilder<CommentsCubit, PaginatedListState<Comment>>(
        builder: (context, state) {
          final hasComments = state.items.isNotEmpty;
          final isLoaded = state.status == PaginatedStatus.success ||
              (state.status == PaginatedStatus.loading && hasComments);

          return PaginatedPageScaffold(
            appBar: AppBar(
              title: Text(LocaleKeys.comments_feed.tr()),
            ),
            body: MasterDetailLayout(
              masterBuilder: (isWide) => PaginatedListBody(
                showInitialLoading:
                    state.status == PaginatedStatus.loading && !hasComments,
                showRefreshLoading:
                    state.status == PaginatedStatus.loading && hasComments,
                isFailure: state.status == PaginatedStatus.failure,
                errorMessage: state.errorMessage,
                loading: CommentsListSkeleton(
                  horizontalPadding: paginatedHorizontalPadding(
                    MediaQuery.sizeOf(context).width,
                    maxContentWidth: CommentsScreen._maxContentWidth,
                    minPadding: 24,
                  ),
                ),
                content: isLoaded
                    ? _buildList(context, state, isWide: isWide)
                    : const SizedBox.shrink(),
              ),
              detail: _selected == null
                  ? null
                  : CommentDetailScreen(
                      commentId: _selected!.id,
                      comment: _selected,
                      embedded: true,
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    PaginatedListState<Comment> state, {
    required bool isWide,
  }) {
    return PaginatedFeedScrollView(
      maxContentWidth: CommentsScreen._maxContentWidth,
      minHorizontalPadding: 24,
      pagination: paginatedBar(
        total: state.total,
        currentPage: state.currentPage,
        limit: state.limit,
        itemsOnPage: state.items.length,
        itemLabel: LocaleKeys.comments_comments_count.tr(),
        onPageSelected: (page) => context.read<CommentsCubit>().goToPage(page),
      ),
      sliver: SliverList.separated(
        itemCount: state.items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final comment = state.items[index];
          return CommentListCard(
            comment: comment,
            onTap: () => _onTap(context, comment, isWide: isWide),
          );
        },
      ),
    );
  }
}
