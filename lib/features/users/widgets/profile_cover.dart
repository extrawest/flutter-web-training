import 'package:flutter/material.dart';

import '../utils/user_seed_colors.dart';

class ProfileCover extends StatelessWidget {
  const ProfileCover({super.key, required this.seed});

  final String seed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = seedGradientColors(colorScheme, seed);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors[0].withValues(alpha: 0.9),
            Color.lerp(colors[1], colorScheme.surface, 0.35)!,
            colorScheme.surface,
          ],
          stops: const [0, 0.55, 1],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}
