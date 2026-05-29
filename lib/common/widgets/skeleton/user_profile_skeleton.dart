import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';
import 'package:flutter_web_training/features/users/widgets/user_profile_header.dart';

class UserProfileSkeleton extends StatelessWidget {
  const UserProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    const coverHeight = UserProfileHeader.coverHeight;
    const avatarRadius = UserProfileHeader.avatarRadius;
    const avatarOverlap = UserProfileHeader.avatarRadius;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: coverHeight,
                width: double.infinity,
                child: SkeletonContainer(borderRadius: BorderRadius.zero),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: UserProfileHeader.maxContentWidth,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(20, avatarOverlap + 16, 20, 24),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SkeletonContainer(height: 22, width: 200),
                            SizedBox(height: 10),
                            SkeletonContainer(height: 24, width: 56),
                            SizedBox(height: 14),
                            SkeletonContainer(height: 14, width: 180),
                            SizedBox(height: 8),
                            SkeletonContainer(height: 14, width: 140),
                            SizedBox(height: 20),
                            SkeletonContainer(height: 12, width: 120),
                            SizedBox(height: 24),
                            SkeletonContainer(
                              height: 48,
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 20,
                        top: -avatarRadius,
                        child: SkeletonContainer(
                          width: avatarRadius * 2,
                          height: avatarRadius * 2,
                          borderRadius: BorderRadius.all(Radius.circular(avatarRadius)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
