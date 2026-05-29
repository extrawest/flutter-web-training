import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'application.dart';
import 'common/assets.dart';
import 'common/router.dart';
import 'common/services/services.dart';
import 'common/widgets/widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dsn = await loadSentryDsn();
  const environment = String.fromEnvironment('FLAVOR', defaultValue: 'dev');

  await SentryFlutter.init(
    (options) {
      if (dsn != null) {
        options.dsn = dsn;
        options.environment = environment;
        options.tracesSampleRate = kReleaseMode ? 0.2 : 1.0;
        options.enableLogs = true;
        SentryService.markEnabled();
      }
    },
    appRunner: _runApp,
  );
}

Future<void> _runApp() async {
  await AppBootstrapper().bootstrap();
  setupRouterListener();

  runApp(
    EasyLocalization(
      supportedLocales: LocalizationService.supportedLocales,
      path: translationsFolderPath,
      fallbackLocale: LocalizationService.englishLocale,
      child: const RepositoriesHolder(
        child: GlobalBlocProvider(
          child: Application(),
        ),
      ),
    ),
  );
}
