import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';
import 'package:flutter_web_training/features/users/users_list_layout.dart';

class UsersListSkeleton extends StatelessWidget {
  const UsersListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > UsersListLayout.wideBreakpoint;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: UsersListLayout.maxContentWidth,
            ),
            child: isWide ? _buildGrid(context) : _buildList(context),
          ),
        );
      },
    );
  }

  Widget _buildGrid(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(UsersListLayout.gridSpacing),
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: UsersListLayout.gridMaxCrossAxisExtent,
        childAspectRatio: UsersListLayout.gridChildAspectRatio,
        crossAxisSpacing: UsersListLayout.gridSpacing,
        mainAxisSpacing: UsersListLayout.gridSpacing,
      ),
      itemBuilder: (context, index) => const _UserCardSkeleton(isGrid: true),
    );
  }

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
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
