import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/router.dart';
import 'features/theme/theme.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    final themeState = context.select((ThemeBloc bloc) => bloc.state);
    return MaterialApp.router(
      title: 'Flutter Web Training',
      routerConfig: goRouter,
      darkTheme: darkTheme,
      theme: themeState.getThemeData(View.of(context).platformDispatcher.platformBrightness),
      themeMode: themeState.themeMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
