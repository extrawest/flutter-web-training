import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';

import '../models/user.dart';
import 'user_initials.dart';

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

    Widget avatar = ClipOval(
      child: CachedNetworkImage(
        imageUrl: proxiedImageUrl(user.picture),
        width: size,
        height: size,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 200),
        placeholder: (_, _) => UserAvatarFallback(user: user, size: size),
        errorWidget: (_, _, _) => UserAvatarFallback(user: user, size: size),
      ),
    );

    if (heroTag != null) {
      avatar = Hero(tag: heroTag!, child: avatar);
    }

    return avatar;
  }
}

class UserAvatarFallback extends StatelessWidget {
  const UserAvatarFallback({
    super.key,
    required this.user,
    required this.size,
  });

  final User user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final gradientColors = _avatarGradientColors(colorScheme, user.id);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        userInitials(user),
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.3,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

List<Color> _avatarGradientColors(ColorScheme scheme, String seed) {
  final palette = <List<Color>>[
    [scheme.primary, scheme.secondary],
    [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
    [const Color(0xFF0EA5E9), const Color(0xFF6366F1)],
    [const Color(0xFF14B8A6), const Color(0xFF3B82F6)],
  ];

  return palette[seed.hashCode.abs() % palette.length];
}
