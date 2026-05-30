import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/posts_list_skeleton.dart';

import '../bloc/posts_bloc.dart';
import 'bottom_loader.dart';
import 'post_list_item.dart';

class PostsList extends StatefulWidget {
  const PostsList({super.key});

  @override
  State<PostsList> createState() => _PostsListState();
}

class _PostsListState extends State<PostsList> {
  static const _maxContentWidth = 650.0;

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = _horizontalPadding(constraints.maxWidth);

        return BlocBuilder<PostBloc, PostsState>(
          builder: (context, state) {
            switch (state.status) {
              case PostsStatus.failure:
                return const Center(child: Text('failed to fetch posts'));
              case PostsStatus.success:
                if (state.posts.isEmpty) {
                  return const Center(child: Text('no posts'));
                }
                return ListView.builder(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    12,
                    horizontalPadding,
                    12,
                  ),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return index >= state.posts.length
                        ? const BottomLoader()
                        : PostListItem(post: state.posts[index]);
                  },
                  itemCount: state.hasReachedMax
                      ? state.posts.length
                      : state.posts.length + 1,
                  controller: _scrollController,
                );
              default:
                return PostsListSkeleton(horizontalPadding: horizontalPadding);
            }
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<PostBloc>().add(PostsFetchEvent());
    }
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - _maxContentWidth) / 2;
    return side > minPadding ? side : minPadding;
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) {
      return false;
    }
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }
}
