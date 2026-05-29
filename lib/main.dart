import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'application.dart';
import 'common/assets.dart';
import 'common/router.dart';
import 'common/services/services.dart';
import 'common/widgets/widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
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
  } catch (e, stack) {
    debugPrint('FATAL ERROR DURING INIT: $e');
    debugPrint('STACKTRACE: $stack');

    runApp(MaterialApp(
      home: Scaffold(
        body: Center(child: SelectableText('Initialization Error: $e')),
      ),
    ));
  }
}
