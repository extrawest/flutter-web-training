import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/router.dart';
import 'package:flutter_web_training/common/widgets/app_shell/sidebar_brand.dart';
import 'package:flutter_web_training/common/widgets/app_shell/sidebar_nav_item.dart';
import 'package:flutter_web_training/common/widgets/sentry_debug_panel.dart';
import 'package:go_router/go_router.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.currentLocation,
  });

  final String currentLocation;

  bool _isSelected(String route) {
    if (route == usersRoute || route == homeRoute) {
      return currentLocation == usersRoute || currentLocation == homeRoute;
    }
    return currentLocation == route;
  }

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerTheme.color;

    return Material(
      color: Colors.transparent,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          const SidebarBrand(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Divider(color: dividerColor, height: 1),
          ),
          const SizedBox(height: 8),
          SidebarNavItem(
            icon: Icons.people_outline,
            label: 'Users',
            selected: _isSelected(usersRoute),
            onTap: () => context.go(usersRoute),
          ),
          SidebarNavItem(
            icon: Icons.article_outlined,
            label: 'Posts',
            selected: _isSelected(postsRoute),
            onTap: () => context.go(postsRoute),
          ),
          const SentryDebugPanel(),
        ],
      ),
    );
  }
}
