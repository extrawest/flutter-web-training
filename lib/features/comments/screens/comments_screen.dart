import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  static const _horizontalPadding = 24.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommentsCubit(
        commentsRepository: context.read<CommentsRepository>(),
      )..fetchComments(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          title: Text(LocaleKeys.comments_feed.tr()),
        ),
        body: BlocBuilder<CommentsCubit, CommentsState>(
          builder: (context, state) {
            if (state.status == CommentsStatus.loading && state.comments.isEmpty) {
              return const CommentsListSkeleton();
            }

            if (state.status == CommentsStatus.failure) {
              return Center(
                child: Text(LocaleKeys.common_error.tr(args: [state.errorMessage ?? ''])),
              );
            }

            if (state.status == CommentsStatus.success ||
                (state.status == CommentsStatus.loading && state.comments.isNotEmpty)) {
              final isLoading = state.status == CommentsStatus.loading;

              return LayoutBuilder(
                builder: (context, constraints) {
                  final horizontalPadding =
                      _contentHorizontalPadding(constraints.maxWidth);

                  return Column(
                    children: [
                      Expanded(
                        child: isLoading
                            ? CommentsListSkeleton(
                                horizontalPadding: horizontalPadding,
                              )
                            : ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  16,
                                  horizontalPadding,
                                  16,
                                ),
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: state.comments.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 12),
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
                      ),
                      PaginationBar(
                        currentPage: state.currentPage,
                        totalItems: state.total,
                        pageSize: state.limit,
                        itemsOnPage: state.comments.length,
                        itemLabel: LocaleKeys.comments_comments_count.tr(),
                        onPageSelected: (page) =>
                            context.read<CommentsCubit>().goToPage(page),
                      ),
                    ],
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  static double _contentHorizontalPadding(double width) {
    final side = (width - _maxContentWidth) / 2;
    return side > _horizontalPadding ? side : _horizontalPadding;
  }
}
