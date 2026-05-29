import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class PostsListSkeleton extends StatelessWidget {
  const PostsListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 8,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => const _PostItemSkeleton(),
    );
  }
}

class _PostItemSkeleton extends StatelessWidget {
  const _PostItemSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonContainer(height: 16, width: 220),
          SizedBox(height: 10),
          SkeletonContainer(height: 12),
          SizedBox(height: 6),
          SkeletonContainer(height: 12, width: 280),
        ],
      ),
    );
  }
}
