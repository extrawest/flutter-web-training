import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/router.dart';
import 'package:flutter_web_training/common/widgets/app_sidebar.dart';
import 'package:flutter_web_training/features/posts/screens/posts_screen.dart';
import 'package:flutter_web_training/features/users/screens/users_screen.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _desktopBreakpoint = 600.0;
  static const _sidebarWidth = 260.0;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final isDesktop = MediaQuery.sizeOf(context).width > _desktopBreakpoint;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: isDesktop
          ? null
          : AppBar(
              title: const Text('Flutter Web Training'),
              leading: Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
            ),
      drawer: isDesktop
          ? null
          : Drawer(
              child: AppSidebar(currentLocation: location),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Container(
              width: _sidebarWidth,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                border: Border(
                  right: BorderSide(
                    color: colorScheme.onSurface.withValues(alpha: 0.08),
                  ),
                ),
              ),
              child: AppSidebar(currentLocation: location),
            ),
          Expanded(child: _buildContent(location)),
        ],
      ),
    );
  }

  Widget _buildContent(String location) {
    if (location == usersRoute || location == homeRoute) {
      return const UsersScreen();
    }
    if (location == postsRoute) {
      return const PostsScreen();
    }
    return const Center(child: Text('Select a section'));
  }
}
