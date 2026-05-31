import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/router.dart';
import 'package:flutter_web_training/common/widgets/app_brand_icon.dart';
import 'package:flutter_web_training/common/widgets/language_switcher.dart';
import 'package:flutter_web_training/common/widgets/sentry_debug_panel.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.currentLocation,
  });

  final String currentLocation;

  bool _isSelected(String route) {
    if (route == usersRoute || route == homeRoute) {
      return currentLocation == usersRoute ||
          currentLocation == homeRoute ||
          currentLocation.startsWith('/user/');
    }
    if (route == postsRoute) {
      return currentLocation == postsRoute ||
          currentLocation.startsWith('/post/');
    }
    if (route == commentsRoute) {
      return currentLocation == commentsRoute ||
          currentLocation.startsWith('/comment/');
    }
    return currentLocation == route;
  }

  void _navigateTo(BuildContext context, String route) {
    context.go(route);
    if (Scaffold.maybeOf(context)?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerTheme.color;

    return Material(
      color: Colors.transparent,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          const _SidebarBrand(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Divider(color: dividerColor, height: 1),
          ),
          const SizedBox(height: 8),
          _SidebarNavItem(
            icon: Icons.people_outline,
            label: LocaleKeys.nav_users.tr(),
            selected: _isSelected(usersRoute),
            onTap: () => _navigateTo(context, usersRoute),
          ),
          _SidebarNavItem(
            icon: Icons.article_outlined,
            label: LocaleKeys.nav_posts.tr(),
            selected: _isSelected(postsRoute),
            onTap: () => _navigateTo(context, postsRoute),
          ),
          _SidebarNavItem(
            icon: Icons.chat_bubble_outline,
            label: LocaleKeys.nav_comments.tr(),
            selected: _isSelected(commentsRoute),
            onTap: () => _navigateTo(context, commentsRoute),
          ),
          const LanguageSwitcher(),
          const SentryDebugPanel(),
        ],
      ),
    );
  }
}

class _SidebarBrand extends StatelessWidget {
  const _SidebarBrand();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
      child: Row(
        children: [
          const AppBrandIcon(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.app_title.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  LocaleKeys.app_subtitle.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarNavItem extends StatefulWidget {
  const _SidebarNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_SidebarNavItem> createState() => _SidebarNavItemState();
}

class _SidebarNavItemState extends State<_SidebarNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final backgroundColor = widget.selected
        ? colorScheme.primary.withValues(alpha: 0.12)
        : _hovered
            ? colorScheme.onSurface.withValues(alpha: 0.06)
            : Colors.transparent;

    final iconColor = widget.selected
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    final textColor = widget.selected
        ? colorScheme.primary
        : colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(12),
            hoverColor: Colors.transparent,
            splashColor: colorScheme.primary.withValues(alpha: 0.08),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(widget.icon, size: 22, color: iconColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight:
                            widget.selected ? FontWeight.w600 : FontWeight.w500,
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
