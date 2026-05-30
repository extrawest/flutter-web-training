import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class UserPostFeedSkeleton extends StatelessWidget {
  const UserPostFeedSkeleton({super.key, this.horizontalPadding = 16});

  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final borderColor = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08);

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 4,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            border: Border.all(color: borderColor),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(14),
                child: Row(
                  children: [
                    SkeletonContainer(
                      width: 36,
                      height: 36,
                      borderRadius: BorderRadius.all(Radius.circular(18)),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: SkeletonContainer(height: 12)),
                    SizedBox(width: 12),
                    SkeletonContainer(height: 12, width: 72),
                  ],
                ),
              ),
              AspectRatio(
                aspectRatio: 16 / 9,
                child: SkeletonContainer(borderRadius: BorderRadius.zero),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonContainer(height: 12),
                    SizedBox(height: 8),
                    SkeletonContainer(height: 12, width: 240),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: SkeletonContainer(height: 12, width: 80),
              ),
            ],
          ),
        );
      },
    );
  }
}
