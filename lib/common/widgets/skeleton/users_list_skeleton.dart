import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class UsersListSkeleton extends StatelessWidget {
  const UsersListSkeleton({super.key});

  static const _wideBreakpoint = 800.0;
  static const _maxContentWidth = 1200.0;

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
    const gridSpacing = 24.0;
    final side = (width - _maxContentWidth) / 2;
    return side > gridSpacing ? side : gridSpacing;
  }

  Widget _buildGrid(double horizontalPadding) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 24, horizontalPadding, 24),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280,
        childAspectRatio: 0.82,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
      ),
      itemBuilder: (context, index) => const _UserCardSkeleton(isGrid: true),
    );
  }

  Widget _buildList(double horizontalPadding) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => const _UserCardSkeleton(isGrid: false),
    );
  }
}

class _UserCardSkeleton extends StatelessWidget {
  const _UserCardSkeleton({required this.isGrid});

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
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Column(
        children: [
          SkeletonContainer(
            width: 90,
            height: 90,
            borderRadius: BorderRadius.all(Radius.circular(45)),
          ),
          SizedBox(height: 16),
          SkeletonContainer(height: 14, width: 130),
          SizedBox(height: 8),
          SkeletonContainer(height: 22, width: 56),
          Spacer(),
          SkeletonContainer(height: 12, width: 96),
        ],
      ),
    );
  }

  Widget _buildListLayout() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          SkeletonContainer(
            width: 56,
            height: 56,
            borderRadius: BorderRadius.all(Radius.circular(28)),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonContainer(height: 14, width: 150),
                SizedBox(height: 8),
                SkeletonContainer(height: 22, width: 48),
              ],
            ),
          ),
          SkeletonContainer(width: 20, height: 20),
        ],
      ),
    );
  }
}
