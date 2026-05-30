import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/posts_list_skeleton.dart';

import '../bloc/posts_bloc.dart';
import 'post_list_item.dart';

class PostsList extends StatelessWidget {
  const PostsList({super.key});

  static const _maxContentWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = _horizontalPadding(constraints.maxWidth);

        return BlocBuilder<PostBloc, PostsState>(
          builder: (context, state) {
            if (state.status == PostsStatus.loading && state.posts.isEmpty) {
              return PostsListSkeleton(horizontalPadding: horizontalPadding);
            }

            if (state.status == PostsStatus.failure) {
              return const Center(child: Text('failed to fetch posts'));
            }

            if (state.posts.isEmpty) {
              return const Center(child: Text('no posts'));
            }

            final isLoading = state.status == PostsStatus.loading;

            return Column(
              children: [
                Expanded(
                  child: isLoading
                      ? PostsListSkeleton(horizontalPadding: horizontalPadding)
                      : ListView.builder(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            12,
                            horizontalPadding,
                            12,
                          ),
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: state.posts.length,
                          itemBuilder: (context, index) {
                            return PostListItem(post: state.posts[index]);
                          },
                        ),
                ),
                PaginationBar(
                  currentPage: state.currentPage,
                  totalItems: state.total,
                  pageSize: state.limit,
                  itemsOnPage: state.posts.length,
                  itemLabel: 'posts',
                  onPageSelected: (page) => context
                      .read<PostBloc>()
                      .add(PostsFetchPageEvent(page)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - _maxContentWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
