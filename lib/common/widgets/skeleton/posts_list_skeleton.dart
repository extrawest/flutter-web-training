import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class PostsListSkeleton extends StatelessWidget {
  const PostsListSkeleton({super.key});

  static const _wideBreakpoint = 800.0;
  static const _maxContentWidth = 1200.0;
  static const _gridMaxExtent = 300.0;
  static const _gridAspectRatio = 0.78;
  static const _gridSpacing = 24.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > _wideBreakpoint;
        final horizontalPadding = _horizontalPadding(constraints.maxWidth);

        return isWide
            ? _buildGrid(horizontalPadding)
            : _buildList(horizontalPadding);
      },
    );
  }

  static double _horizontalPadding(double width) {
    final side = (width - _maxContentWidth) / 2;
    return side > _gridSpacing ? side : _gridSpacing;
  }

  Widget _buildGrid(double horizontalPadding) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        _gridSpacing,
        horizontalPadding,
        _gridSpacing,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: _gridMaxExtent,
        childAspectRatio: _gridAspectRatio,
        crossAxisSpacing: _gridSpacing,
        mainAxisSpacing: _gridSpacing,
      ),
      itemBuilder: (context, index) => const _PostCardSkeleton(isGrid: true),
    );
  }

  Widget _buildList(double horizontalPadding) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 8,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => const _PostCardSkeleton(isGrid: false),
    );
  }
}

class _PostCardSkeleton extends StatelessWidget {
  const _PostCardSkeleton({required this.isGrid});

  final bool isGrid;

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
      child: isGrid ? _buildGridLayout() : _buildListLayout(),
    );
  }

  Widget _buildGridLayout() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: SkeletonContainer(borderRadius: BorderRadius.zero),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonContainer(height: 12),
                SizedBox(height: 8),
                SkeletonContainer(height: 12, width: 180),
                Spacer(),
                SkeletonContainer(height: 12, width: 120),
                SizedBox(height: 10),
                SkeletonContainer(height: 12, width: 80),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListLayout() {
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          SkeletonContainer(
            width: 96,
            height: 72,
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonContainer(height: 14),
                SizedBox(height: 8),
                SkeletonContainer(height: 12, width: 140),
                SizedBox(height: 8),
                SkeletonContainer(height: 12, width: 100),
              ],
            ),
          ),
          SkeletonContainer(width: 20, height: 20),
        ],
      ),
    );
  }
}
