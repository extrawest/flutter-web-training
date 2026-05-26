import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/screens/open_source_licenses_screen.dart';
import 'package:flutter_web_training/common/screens/screens.dart';
import 'package:flutter_web_training/common/screens/splash_screen.dart';
import 'package:flutter_web_training/features/app_update/screens/app_update_required_screen.dart';
import 'package:flutter_web_training/features/users/screens/user_detail_screen.dart';
import 'package:flutter_web_training/features/users/screens/user_posts_screen.dart';
import 'package:go_router/go_router.dart';

// Константы путей
const String splashRoute = '/splash';
const String homeRoute = '/';
const String usersRoute = '/users';
const String postsRoute = '/posts';

// Динамические пути для Users
const String userDetailRoute = '/user/:userId';
const String userPostsSubRoute = 'posts';

const String openSourceLicensesPageRoute = '/open-source-licenses';
const String appUpdateRequiredRoute = '/app-update-required-route';

final goRouter = GoRouter(
  initialLocation: splashRoute,
  errorBuilder: (context, state) => ErrorScreen(state.error),
  routes: [
    // 1. Сплеш-скрин
    GoRoute(
      path: splashRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
      ),
    ),

    // 2. Главный экран (Shell/Hub)
    // Мы задействуем его для путей "/" и "/users" и "/posts",
    // так как HomeScreen сам решает какой контент показать внутри Row
    GoRoute(
      path: homeRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),

    GoRoute(
      path: usersRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),

    GoRoute(
      path: postsRoute,
      pageBuilder: (context, state) => _TransitionPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),

    // 3. Детали пользователя и его посты (Иерархические роуты)
    GoRoute(
      path: userDetailRoute, // /user/:userId
      pageBuilder: (context, state) {
        final userId = state.pathParameters['userId'] ?? '';
        return _TransitionPage(
          key: state.pageKey,
          child: UserDetailScreen(userId: userId),
        );
      },
      routes: [
        // Вложенный роут: /user/:userId/posts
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

    // 4. Служебные экраны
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

// Твоя кастомная анимация перехода (Fade)
class _TransitionPage extends CustomTransitionPage<dynamic> {
  _TransitionPage({super.key, required super.child})
      : super(
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}