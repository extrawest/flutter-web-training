import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

export '../utils/flutter_flavor.dart';

import '../di/injector_module.dart';
import '../utils/flutter_flavor.dart';
import '../utils/utils.dart';
import 'localization_service.dart';
import 'logger.dart';
import 'theme_box.dart';
import 'web_bootstrap_stub.dart'
    if (dart.library.html) 'web_bootstrap_web.dart';

class AppBootstrapper {
  Future<void> bootstrap() async {
    flutterFlavor = await AppFlavor.fromAppFlavor();

    await configureWebPlatform();

    await InjectorModule.inject();

    if (kIsWeb) {
      final firebaseOptions = flutterFlavor.getFirebaseOptions;
      await Firebase.initializeApp(options: firebaseOptions);

      debugPrint(
        'Firebase Analytics initialized with ID: ${firebaseOptions.measurementId}',
      );
    }

    await LocalizationService().initialize();
    await ThemeBox().initialize();
    await LoggerBootstrapper().setupLogger();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    AppBlocObserver().observe();
  }
}

Future<String?> getApplicationVersion() async {
  final packageInfo = await PackageInfo.fromPlatform();
  return packageInfo.version;
}
