import 'package:firebase_analytics_platform_interface/firebase_analytics_platform_interface.dart';
import 'package:firebase_analytics_web/firebase_analytics_web.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_web/firebase_core_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_strategy/url_strategy.dart';

export '../utils/flutter_flavor.dart';

import '../di/injector_module.dart';
import '../utils/flutter_flavor.dart';
import '../utils/utils.dart';
import 'localization_service.dart';
import 'logger.dart';
import 'theme_box.dart';

class AppBootstrapper {
  Future<void> bootstrap() async {
    flutterFlavor = await AppFlavor.fromAppFlavor();

    if (kIsWeb) {
      FirebaseCoreWeb.registerService('analytics');
      FirebaseAnalyticsPlatform.instance = FirebaseAnalyticsWeb();
    }

    await InjectorModule.inject();

    final firebaseOptions = flutterFlavor.getFirebaseOptions;
    await Firebase.initializeApp(options: firebaseOptions);

    debugPrint(
      'Firebase Analytics initialized with ID: ${firebaseOptions.measurementId}',
    );

    await LocalizationService().initialize();
    await ThemeBox().initialize();
    await LoggerBootstrapper().setupLogger();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    AppBlocObserver().observe();
    setPathUrlStrategy();
  }
}

Future<String?> getApplicationVersion() async {
  final packageInfo = await PackageInfo.fromPlatform();
  return packageInfo.version;
}
