import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/posts_list_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/posts_cubit.dart';
import '../models/post.dart';
import '../repositories/posts_repository.dart';
import '../widgets/post_card.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  static const _wideBreakpoint = 800.0;
  static const _maxContentWidth = 1200.0;
  static const _gridMaxExtent = 300.0;
  static const _gridAspectRatio = 0.78;
  static const _gridSpacing = 24.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostsCubit(
        postsRepository: context.read<PostsRepository>(),
      )..fetchPosts(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          title: Text(LocaleKeys.posts_feed.tr()),
        ),
        body: BlocBuilder<PostsCubit, PostsState>(
          builder: (context, state) {
            if (state.status == PostsStatus.loading && state.posts.isEmpty) {
              return const PostsListSkeleton();
            }

            if (state.status == PostsStatus.failure) {
              return Center(
                child: Text(LocaleKeys.common_error.tr(args: [state.errorMessage ?? ''])),
              );
            }

            if (state.status == PostsStatus.success ||
                (state.status == PostsStatus.loading && state.posts.isNotEmpty)) {
              final isLoading = state.status == PostsStatus.loading;

              return LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > _wideBreakpoint;
                  final horizontalPadding =
                      _horizontalPadding(constraints.maxWidth);

                  return Column(
                    children: [
                      Expanded(
                        child: isLoading
                            ? const PostsListSkeleton()
                            : isWide
                                ? _PostsGrid(
                                    posts: state.posts,
                                    horizontalPadding: horizontalPadding,
                                  )
                                : _PostsList(
                                    posts: state.posts,
                                    horizontalPadding: horizontalPadding,
                                  ),
                      ),
                      PaginationBar(
                        currentPage: state.currentPage,
                        totalItems: state.total,
                        pageSize: state.limit,
                        itemsOnPage: state.posts.length,
                        itemLabel: LocaleKeys.posts_posts_count.tr(),
                        onPageSelected: (page) =>
                            context.read<PostsCubit>().goToPage(page),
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

  static double _horizontalPadding(double width) {
    final side = (width - _maxContentWidth) / 2;
    return side > _gridSpacing ? side : _gridSpacing;
  }
}

class _PostsGrid extends StatelessWidget {
  const _PostsGrid({
    required this.posts,
    required this.horizontalPadding,
  });

  final List<Post> posts;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        PostsScreen._gridSpacing,
        horizontalPadding,
        PostsScreen._gridSpacing,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: PostsScreen._gridMaxExtent,
        childAspectRatio: PostsScreen._gridAspectRatio,
        crossAxisSpacing: PostsScreen._gridSpacing,
        mainAxisSpacing: PostsScreen._gridSpacing,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          post: post,
          onTap: () => context.push('/post/${post.id}', extra: post),
          isGrid: true,
        );
      },
    );
  }
}

class _PostsList extends StatelessWidget {
  const _PostsList({
    required this.posts,
    required this.horizontalPadding,
  });

  final List<Post> posts;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: posts.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          post: post,
          onTap: () => context.push('/post/${post.id}', extra: post),
          isGrid: false,
        );
      },
    );
  }
}
