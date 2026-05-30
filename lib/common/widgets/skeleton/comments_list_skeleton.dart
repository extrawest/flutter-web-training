import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class CommentsListSkeleton extends StatelessWidget {
  const CommentsListSkeleton({super.key, this.horizontalPadding = 24});

  final double horizontalPadding;

  static const _maxContentWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = horizontalPadding == 24
            ? _contentHorizontalPadding(constraints.maxWidth)
            : horizontalPadding;

        return ListView.separated(
          padding: EdgeInsets.fromLTRB(padding, 16, padding, 16),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: 8,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) => const _CommentListItemSkeleton(),
        );
      },
    );
  }

  static double _contentHorizontalPadding(double width) {
    const minPadding = 24.0;
    final side = (width - _maxContentWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}

class _CommentListItemSkeleton extends StatelessWidget {
  const _CommentListItemSkeleton();

  static const _cardRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final borderColor = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _cardRadius,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        border: Border.all(color: borderColor),
      ),
      child: const Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonContainer(
              width: 44,
              height: 44,
              borderRadius: BorderRadius.all(Radius.circular(22)),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: SkeletonContainer(height: 14, width: 120),
                      ),
                      SizedBox(width: 8),
                      SkeletonContainer(height: 12, width: 72),
                    ],
                  ),
                  SizedBox(height: 10),
                  SkeletonContainer(height: 12),
                  SizedBox(height: 6),
                  SkeletonContainer(height: 12, width: 280),
                ],
              ),
            ),
            SizedBox(width: 4),
            SkeletonContainer(width: 20, height: 20),
          ],
        ),
      ),
    );
  }
}
