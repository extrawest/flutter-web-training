import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/post_comments_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../cubit/post_comments_cubit.dart';
import '../cubit/post_detail_cubit.dart';
import '../repositories/posts_repository.dart';
import '../widgets/comment_card.dart';

class PostCommentsScreen extends StatelessWidget {
  const PostCommentsScreen({super.key, required this.postId});

  final String postId;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => PostDetailCubit(
            postsRepository: context.read<PostsRepository>(),
          )..fetchPostDetail(postId),
        ),
        BlocProvider(
          create: (context) => PostCommentsCubit(
            postsRepository: context.read<PostsRepository>(),
          )..fetchComments(postId),
        ),
      ],
      child: Scaffold(
        appBar: SubpageAppBar(title: LocaleKeys.posts_comments.tr()),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = _horizontalPadding(constraints.maxWidth);

            return BlocBuilder<PostCommentsCubit, PostCommentsState>(
              builder: (context, commentsState) {
                if (commentsState.status == PostCommentsStatus.loading &&
                    commentsState.comments.isEmpty) {
                  return PostCommentsSkeleton(
                    horizontalPadding: horizontalPadding,
                  );
                }

                if (commentsState.status == PostCommentsStatus.failure) {
                  return Center(
                    child: Text(
                      LocaleKeys.common_error.tr(
                        args: [commentsState.errorMessage ?? ''],
                      ),
                    ),
                  );
                }

                if (commentsState.status == PostCommentsStatus.success ||
                    (commentsState.status == PostCommentsStatus.loading &&
                        commentsState.comments.isNotEmpty)) {
                  if (commentsState.comments.isEmpty) {
                    return Center(child: Text(LocaleKeys.posts_no_comments.tr()));
                  }

                  final isLoading =
                      commentsState.status == PostCommentsStatus.loading;

                  return Column(
                    children: [
                      Expanded(
                        child: isLoading
                            ? PostCommentsSkeleton(
                                horizontalPadding: horizontalPadding,
                              )
                            : ListView.builder(
                                padding: EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  16,
                                  horizontalPadding,
                                  16,
                                ),
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: commentsState.comments.length,
                                itemBuilder: (context, index) {
                                  return CommentCard(
                                    comment: commentsState.comments[index],
                                  );
                                },
                              ),
                      ),
                      PaginationBar(
                        currentPage: commentsState.currentPage,
                        totalItems: commentsState.total,
                        pageSize: commentsState.limit,
                        itemsOnPage: commentsState.comments.length,
                        itemLabel: LocaleKeys.posts_comments_count.tr(),
                        onPageSelected: (page) => context
                            .read<PostCommentsCubit>()
                            .goToPage(postId, page),
                      ),
                    ],
                  );
                }

                return const SizedBox.shrink();
              },
            );
          },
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
