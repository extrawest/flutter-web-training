import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/screens/open_source_licenses_screen.dart';
import 'package:flutter_web_training/common/screens/screens.dart';
import 'package:flutter_web_training/common/screens/splash_screen.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';
import 'package:flutter_web_training/common/widgets/deferred_screen.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_post_feed_skeleton.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_profile_skeleton.dart';
import 'package:flutter_web_training/features/app_update/screens/app_update_required_screen.dart';
import 'package:flutter_web_training/features/comments/screens/comment_detail_screen.dart';
import 'package:flutter_web_training/features/comments/screens/comments_screen.dart';
import 'package:flutter_web_training/features/posts/screens/post_comments_screen.dart';
import 'package:flutter_web_training/features/posts/screens/post_detail_screen.dart';
import 'package:flutter_web_training/features/posts/screens/posts_screen.dart';
import 'package:flutter_web_training/features/users/screens/users_screen.dart';
import 'package:flutter_web_training/features/users/users_deferred.dart' deferred as users_deferred;
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

const String splashRoute = '/splash';
const String homeRoute = '/';
const String usersRoute = '/users';
const String postsRoute = '/posts';
const String commentsRoute = '/comments';

const String userDetailRoute = '/user/:userId';
const String userPostsSubRoute = 'posts';

const String postDetailRoute = '/post/:postId';
const String postCommentsSubRoute = 'comments';

const String commentDetailRoute = '/comment/:commentId';

const String openSourceLicensesPageRoute = '/open-source-licenses';
const String appUpdateRequiredRoute = '/app-update-required-route';

final goRouter = GoRouter(
  initialLocation: splashRoute,
  errorBuilder: (context, state) => ErrorScreen(state.error),
  observers: [
    if (kIsWeb) FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
  ],

  routes: [
    GoRoute(
      path: splashRoute,
      pageBuilder: (context, state) => NoTransitionPage(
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
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const UsersScreen(),
          ),
        ),
        GoRoute(
          path: postsRoute,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const PostsScreen(),
          ),
        ),
        GoRoute(
          path: commentsRoute,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const CommentsScreen(),
          ),
        ),
        GoRoute(
          path: commentDetailRoute,
          pageBuilder: (context, state) {
            final commentId = state.pathParameters['commentId'] ?? '';
            return NoTransitionPage(
              key: state.pageKey,
              child: CommentDetailScreen(commentId: commentId),
            );
          },
        ),
        GoRoute(
          path: postDetailRoute,
          pageBuilder: (context, state) {
            final postId = state.pathParameters['postId'] ?? '';
            return NoTransitionPage(
              key: state.pageKey,
              child: PostDetailScreen(postId: postId),
            );
          },
          routes: [
            GoRoute(
              path: postCommentsSubRoute,
              pageBuilder: (context, state) {
                final postId = state.pathParameters['postId'] ?? '';
                return NoTransitionPage(
                  key: state.pageKey,
                  child: PostCommentsScreen(postId: postId),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: userDetailRoute,
          pageBuilder: (context, state) {
            final userId = state.pathParameters['userId'] ?? '';
            return NoTransitionPage(
              key: state.pageKey,
              child: DeferredScreen(
                libraryLoader: users_deferred.loadLibrary,
                loading: Scaffold(
                  appBar: SubpageAppBar(title: LocaleKeys.users_profile.tr()),
                  body: const UserProfileSkeleton(),
                ),
                screenBuilder: () =>
                    users_deferred.UserDetailScreen(userId: userId),
              ),
            );
          },
          routes: [
            GoRoute(
              path: userPostsSubRoute,
              pageBuilder: (context, state) {
                final userId = state.pathParameters['userId'] ?? '';
                return NoTransitionPage(
                  key: state.pageKey,
                  child: DeferredScreen(
                    libraryLoader: users_deferred.loadLibrary,
                    loading: Scaffold(
                      appBar: SubpageAppBar(title: LocaleKeys.users_posts.tr()),
                      body: const UserPostFeedSkeleton(),
                    ),
                    screenBuilder: () =>
                        users_deferred.UserPostsScreen(userId: userId),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: openSourceLicensesPageRoute,
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: const OpenSourceLicensesScreen(),
      ),
    ),
    GoRoute(
      path: appUpdateRequiredRoute,
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: const AppUpdateRequiredScreen(),
      ),
    ),
  ],
);

bool _routerListenerAttached = false;
String? _lastTrackedLocation;

void setupRouterListener() {
  if (!kIsWeb || _routerListenerAttached) {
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
    log.severe('_trackRoute', e, st);
    await SentryService.captureException(e, st, method: '_trackRoute');
  }
}
