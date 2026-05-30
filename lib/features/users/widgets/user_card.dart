import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../models/user.dart';
import 'user_avatar.dart';

class UserCard extends StatefulWidget {
  const UserCard({
    super.key,
    required this.user,
    required this.onTap,
    this.isGrid = true,
  });

  final User user;
  final VoidCallback onTap;
  final bool isGrid;

  @override
  State<UserCard> createState() => _UserCardState();
}

class _UserCardState extends State<UserCard> {
  bool _hovered = false;

  static const _cardRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: _cardRadius,
            color: colorScheme.surfaceContainerHighest,
            border: Border.all(
              color: colorScheme.onSurface.withValues(alpha: _hovered ? 0.12 : 0.08),
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(alpha: 0.14),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              borderRadius: _cardRadius,
              hoverColor: colorScheme.primary.withValues(alpha: 0.04),
              splashColor: colorScheme.primary.withValues(alpha: 0.08),
              child: widget.isGrid
                  ? _GridCardContent(user: widget.user)
                  : _ListCardContent(user: widget.user),
            ),
          ),
        ),
      ),
    );
  }
}

class _GridCardContent extends StatelessWidget {
  const _GridCardContent({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UserAvatar(
            user: user,
            radius: 45,
            heroTag: 'user-${user.id}',
          ),
          const SizedBox(height: 16),
          Text(
            user.fullName,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Center(child: UserTitleChip(title: user.title)),
          const Spacer(),
          const _ViewProfileAction(),
        ],
      ),
    );
  }
}

class _ListCardContent extends StatelessWidget {
  const _ListCardContent({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          UserAvatar(
            user: user,
            radius: 28,
            heroTag: 'user-${user.id}',
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  user.fullName,
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                UserTitleChip(title: user.title),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class UserTitleChip extends StatelessWidget {
  const UserTitleChip({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: colorScheme.onSecondaryContainer,
            ),
      ),
    );
  }
}

class _ViewProfileAction extends StatelessWidget {
  const _ViewProfileAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.person_outline_rounded,
          size: 16,
          color: colorScheme.primary.withValues(alpha: 0.8),
        ),
        const SizedBox(width: 6),
        Text(
          LocaleKeys.users_view_profile.tr(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colorScheme.primary.withValues(alpha: 0.85),
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}
