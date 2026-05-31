import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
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
      child: BlocBuilder<PostsCubit, PostsState>(
        builder: (context, state) {
          final hasPosts = state.posts.isNotEmpty;
          final isLoaded = state.status == PostsStatus.success ||
              (state.status == PostsStatus.loading && hasPosts);

          return PaginatedPageScaffold(
            appBar: AppBar(
              title: Text(LocaleKeys.posts_feed.tr()),
            ),
            body: PaginatedListBody(
              showInitialLoading: state.status == PostsStatus.loading && !hasPosts,
              showRefreshLoading: state.status == PostsStatus.loading && hasPosts,
              isFailure: state.status == PostsStatus.failure,
              errorMessage: state.errorMessage,
              loading: const PostsListSkeleton(),
              content: isLoaded
                  ? LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > _wideBreakpoint;
                        final horizontalPadding = paginatedHorizontalPadding(
                          constraints.maxWidth,
                          maxContentWidth: _maxContentWidth,
                          minPadding: _gridSpacing,
                        );
                        final pagination = paginatedBar(
                          total: state.total,
                          currentPage: state.currentPage,
                          limit: state.limit,
                          itemsOnPage: state.posts.length,
                          itemLabel: LocaleKeys.posts_posts_count.tr(),
                          onPageSelected: (page) =>
                              context.read<PostsCubit>().goToPage(page),
                        );

                        if (isWide) {
                          return _PostsGrid(
                            posts: state.posts,
                            horizontalPadding: horizontalPadding,
                            pagination: pagination,
                          );
                        }

                        return _PostsList(
                          posts: state.posts,
                          horizontalPadding: horizontalPadding,
                          pagination: pagination,
                        );
                      },
                    )
                  : const SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }
}

class _PostsGrid extends StatelessWidget {
  const _PostsGrid({
    required this.posts,
    required this.horizontalPadding,
    required this.pagination,
  });

  final List<Post> posts;
  final double horizontalPadding;
  final PaginationBar? pagination;

  @override
  Widget build(BuildContext context) {
    return PaginatedScrollView(
      pagination: pagination,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            PostsScreen._gridSpacing,
            horizontalPadding,
            PostsScreen._gridSpacing,
          ),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: PostsScreen._gridMaxExtent,
              childAspectRatio: PostsScreen._gridAspectRatio,
              crossAxisSpacing: PostsScreen._gridSpacing,
              mainAxisSpacing: PostsScreen._gridSpacing,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final post = posts[index];
                return PostCard(
                  post: post,
                  onTap: () => context.push('/post/${post.id}', extra: post),
                  isGrid: true,
                );
              },
              childCount: posts.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _PostsList extends StatelessWidget {
  const _PostsList({
    required this.posts,
    required this.horizontalPadding,
    required this.pagination,
  });

  final List<Post> posts;
  final double horizontalPadding;
  final PaginationBar? pagination;

  @override
  Widget build(BuildContext context) {
    return PaginatedScrollView(
      pagination: pagination,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
          sliver: SliverList.separated(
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
          ),
        ),
      ],
    );
  }
}
