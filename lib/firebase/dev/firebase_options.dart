import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Placeholder for Web training. Run `configure_envs_dev.sh` for real mobile config.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'Generate dev Firebase options: sh ./configure_envs_dev.sh',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'dev-placeholder',
    appId: '1:000000000000:web:0000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'flutter-web-training-dev',
  );
}
