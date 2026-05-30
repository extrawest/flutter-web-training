import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/app_sidebar.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const desktopBreakpoint = 600.0;
  static const sidebarWidth = 260.0;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final isDesktop = MediaQuery.sizeOf(context).width > desktopBreakpoint;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: isDesktop
          ? null
          : AppBar(
              title: Text(LocaleKeys.app_title.tr()),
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
              width: sidebarWidth,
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
          Expanded(child: child),
        ],
      ),
    );
  }
}
