import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/cubit/paginated_list_state.dart';
import 'package:flutter_web_training/common/widgets/master_detail_layout.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/posts_list_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/posts_cubit.dart';
import '../models/post.dart';
import '../repositories/posts_repository.dart';
import '../widgets/post_card.dart';
import 'post_detail_screen.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  static const _wideBreakpoint = 800.0;
  static const _maxContentWidth = 1200.0;
  static const _gridMaxExtent = 300.0;
  static const _gridAspectRatio = 0.78;
  static const _gridSpacing = 24.0;

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  Post? _selected;

  void _onTap(BuildContext context, Post post, {required bool isWide}) {
    if (isWide) {
      setState(() => _selected = post);
    } else {
      context.push('/post/${post.id}', extra: post);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostsCubit(
        postsRepository: context.read<PostsRepository>(),
      )..load(),
      child: BlocBuilder<PostsCubit, PaginatedListState<Post>>(
        builder: (context, state) {
          final hasPosts = state.items.isNotEmpty;
          final isLoaded = state.status == PaginatedStatus.success ||
              (state.status == PaginatedStatus.loading && hasPosts);

          return PaginatedPageScaffold(
            appBar: AppBar(
              title: Text(LocaleKeys.posts_feed.tr()),
            ),
            body: MasterDetailLayout(
              masterBuilder: (isWide) => PaginatedListBody(
                showInitialLoading:
                    state.status == PaginatedStatus.loading && !hasPosts,
                showRefreshLoading:
                    state.status == PaginatedStatus.loading && hasPosts,
                isFailure: state.status == PaginatedStatus.failure,
                errorMessage: state.errorMessage,
                loading: const PostsListSkeleton(),
                content: isLoaded
                    ? _buildContent(context, state, selectInPane: isWide)
                    : const SizedBox.shrink(),
              ),
              detail: _selected == null
                  ? null
                  : PostDetailScreen(
                      postId: _selected!.id,
                      previewPost: _selected,
                      embedded: true,
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    PaginatedListState<Post> state, {
    required bool selectInPane,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isGrid = constraints.maxWidth > PostsScreen._wideBreakpoint;
        final horizontalPadding = paginatedHorizontalPadding(
          constraints.maxWidth,
          maxContentWidth: PostsScreen._maxContentWidth,
          minPadding: PostsScreen._gridSpacing,
        );
        final pagination = paginatedBar(
          total: state.total,
          currentPage: state.currentPage,
          limit: state.limit,
          itemsOnPage: state.items.length,
          itemLabel: LocaleKeys.posts_posts_count.tr(),
          onPageSelected: (page) => context.read<PostsCubit>().goToPage(page),
        );

        if (isGrid) {
          return _PostsGrid(
            posts: state.items,
            horizontalPadding: horizontalPadding,
            pagination: pagination,
            onItemTap: (post) => _onTap(context, post, isWide: selectInPane),
          );
        }

        return _PostsList(
          posts: state.items,
          horizontalPadding: horizontalPadding,
          pagination: pagination,
          onItemTap: (post) => _onTap(context, post, isWide: selectInPane),
        );
      },
    );
  }
}

class _PostsGrid extends StatelessWidget {
  const _PostsGrid({
    required this.posts,
    required this.horizontalPadding,
    required this.pagination,
    required this.onItemTap,
  });

  final List<Post> posts;
  final double horizontalPadding;
  final PaginationBar? pagination;
  final ValueChanged<Post> onItemTap;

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
                  onTap: () => onItemTap(post),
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
    required this.onItemTap,
  });

  final List<Post> posts;
  final double horizontalPadding;
  final PaginationBar? pagination;
  final ValueChanged<Post> onItemTap;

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
                onTap: () => onItemTap(post),
                isGrid: false,
              );
            },
          ),
        ),
      ],
    );
  }
}
