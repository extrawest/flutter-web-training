import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';

class UsersListSkeleton extends StatelessWidget {
  const UsersListSkeleton({super.key});

  static const _desktopBreakpoint = 800.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > _desktopBreakpoint;

        return Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: isWide ? _buildGrid() : _buildList(),
          ),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280,
        childAspectRatio: 0.85,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
      ),
      itemBuilder: (context, index) => const _UserCardSkeleton(isGrid: true),
    );
  }

  Widget _buildList() {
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

  @override
  Widget build(BuildContext context) {
    if (isGrid) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SkeletonContainer(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
          SizedBox(height: 12),
          SkeletonContainer(height: 14, width: 120),
          SizedBox(height: 8),
          SkeletonContainer(height: 12, width: 180),
        ],
      );
    }

    return Row(
      children: [
        SkeletonContainer(
          width: 72,
          height: 72,
          borderRadius: BorderRadius.circular(12),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonContainer(height: 14, width: 140),
              SizedBox(height: 8),
              SkeletonContainer(height: 12),
              SizedBox(height: 6),
              SkeletonContainer(height: 12, width: 200),
            ],
          ),
        ),
      ],
    );
  }
}
