import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';

import '../models/user.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.user,
    required this.radius,
    this.heroTag,
  });

  final User user;
  final double radius;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    final colorScheme = Theme.of(context).colorScheme;
    final placeholderColor = colorScheme.surfaceContainerHighest;

    Widget avatar = ClipOval(
      child: Image.network(
        proxiedImageUrl(user.picture),
        width: size,
        height: size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded || frame != null) {
            return child;
          }
          return ColoredBox(color: placeholderColor);
        },
        errorBuilder: (context, error, stackTrace) {
          return ColoredBox(
            color: placeholderColor,
            child: Icon(
              Icons.person_outline,
              size: radius,
              color: colorScheme.onSurfaceVariant,
            ),
          );
        },
      ),
    );

    if (heroTag != null) {
      avatar = Hero(tag: heroTag!, child: avatar);
    }

    return avatar;
  }
}
