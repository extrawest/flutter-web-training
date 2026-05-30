import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/assets.dart';
import 'package:flutter_web_training/common/services/user_avatars_precache.dart';
import 'package:flutter_web_training/features/app_update/cubit/app_version_cubit.dart';
import 'package:flutter_web_training/features/app_update/models/app_version_status.dart';
import 'package:flutter_web_training/features/users/repositories/users_repository.dart';

import 'common/router.dart';
import 'features/theme/theme.dart';

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _onSplashReady());
  }

  Future<void> _onSplashReady() async {
    if (!mounted) {
      return;
    }

    precacheImages(context);
    precacheSvgs();

    await precacheFirstPageUserAvatars(
      context: context,
      usersRepository: context.read<UsersRepository>(),
    );

    if (!mounted) {
      return;
    }

    await context.read<AppVersionCubit>().initializeAndCheckVersion();
  }

  @override
  Widget build(BuildContext context) {
    final themeState = context.select((ThemeBloc bloc) => bloc.state);
    return BlocListener<AppVersionCubit, AppVersionStatus>(
      listener: _onAppVersion,
      child: MaterialApp.router(
        title: 'Flutter Web Training',
        routerConfig: goRouter,
        darkTheme: darkTheme,
        theme: themeState.getThemeData(View.of(context).platformDispatcher.platformBrightness),
        themeMode: themeState.themeMode,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }

  void _onAppVersion(BuildContext context, AppVersionStatus status) {
    if (status.isUpdateRequired) {
      goRouter.go(appUpdateRequiredRoute);
    } else if (status.isLoaded || status.isError) {
      goRouter.go(homeRoute);
    }
  }
}
