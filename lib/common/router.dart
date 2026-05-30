import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/screens/open_source_licenses_screen.dart';
import 'package:flutter_web_training/common/screens/screens.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';
import 'package:flutter_web_training/common/screens/splash_screen.dart';
import 'package:flutter_web_training/features/app_update/screens/app_update_required_screen.dart';
import 'package:flutter_web_training/features/posts/screens/posts_screen.dart';
import 'package:flutter_web_training/features/users/screens/user_detail_screen.dart';
import 'package:flutter_web_training/features/users/screens/user_posts_screen.dart';
import 'package:flutter_web_training/features/users/screens/users_screen.dart';
import 'package:go_router/go_router.dart';

const String splashRoute = '/splash';
const String homeRoute = '/';
const String usersRoute = '/users';
const String postsRoute = '/posts';

const String userDetailRoute = '/user/:userId';
const String userPostsSubRoute = 'posts';

const String openSourceLicensesPageRoute = '/open-source-licenses';
const String appUpdateRequiredRoute = '/app-update-required-route';

final goRouter = GoRouter(
  initialLocation: splashRoute,
  errorBuilder: (context, state) => ErrorScreen(state.error),
  observers: [
    FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
  ],

  routes: [
    GoRoute(
      path: splashRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: homeRoute,
          redirect: (context, state) => usersRoute,
        ),
        GoRoute(
          path: usersRoute,
          pageBuilder: (context, state) => _TransitionPage(
            key: state.pageKey,
            child: const UsersScreen(),
          ),
        ),
        GoRoute(
          path: postsRoute,
          pageBuilder: (context, state) => _TransitionPage(
            key: state.pageKey,
            child: const PostsScreen(),
          ),
        ),
        GoRoute(
          path: userDetailRoute,
          pageBuilder: (context, state) {
            final userId = state.pathParameters['userId'] ?? '';
            return _TransitionPage(
              key: state.pageKey,
              child: UserDetailScreen(userId: userId),
            );
          },
          routes: [
            GoRoute(
              path: userPostsSubRoute,
              pageBuilder: (context, state) {
                final userId = state.pathParameters['userId'] ?? '';
                return _TransitionPage(
                  key: state.pageKey,
                  child: UserPostsScreen(userId: userId),
                );
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: openSourceLicensesPageRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const OpenSourceLicensesScreen(),
      ),
    ),
    GoRoute(
      path: appUpdateRequiredRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const AppUpdateRequiredScreen(),
      ),
    ),
  ],
);

bool _routerListenerAttached = false;
String? _lastTrackedLocation;

void setupRouterListener() {
  if (_routerListenerAttached) {
    return;
  }
  _routerListenerAttached = true;

  goRouter.routerDelegate.addListener(() {
    final String location = goRouter.routerDelegate.currentConfiguration.last.matchedLocation;
    if (_lastTrackedLocation == location) {
      return;
    }
    _lastTrackedLocation = location;

    unawaited(_trackRoute(location));
  });
}

Future<void> _trackRoute(String location) async {
  try {
    await FirebaseAnalytics.instance.logScreenView(
      screenName: location,
      screenClass: location,
    );
  } catch (e, st) {
    await SentryService.captureException(e, st, method: '_trackRoute');
    debugPrint('Analytics logScreenView failed: $e\n$st');
  }
}

class _TransitionPage extends CustomTransitionPage<dynamic> {
  _TransitionPage({super.key, required super.child})
      : super(
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        );
}
