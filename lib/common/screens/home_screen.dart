import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/router.dart';
import 'package:flutter_web_training/common/widgets/sentry_debug_panel.dart';
import 'package:flutter_web_training/features/users/screens/users_screen.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final isDesktop = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: isDesktop ? null : AppBar(title: const Text('DummyAPI')),
      drawer: isDesktop ? null : Drawer(child: _buildMenu(context, location)),
      body: Row(
        children: [
          if (isDesktop)
            Material(
              color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              child: SizedBox(
                width: 250,
                child: _buildMenu(context, location),
              ),
            ),
          const VerticalDivider(width: 1),
          Expanded(
            child: _buildContent(location),
          ),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context, String location) {
    return Material(
      color: Colors.transparent,
      child: ListView(
      children: [
        const DrawerHeader(child: Center(child: Text('DUMMY API WEB'))),
        ListTile(
          leading: const Icon(Icons.people),
          title: const Text('Users'),
          selected: location == usersRoute || location == homeRoute,
          onTap: () => context.go(usersRoute),
        ),
        ListTile(
          leading: const Icon(Icons.article),
          title: const Text('Posts'),
          selected: location == postsRoute,
          onTap: () => context.go(postsRoute),
        ),
        const SentryDebugPanel(),
      ],
      ),
    );
  }

  Widget _buildContent(String location) {
    if (location == usersRoute || location == homeRoute) {
      return const UsersScreen();
    }
    if (location == postsRoute) {
      return const Center(child: Text('Posts list will be here'));
    }
    return const Center(child: Text('Select a section'));
  }
}