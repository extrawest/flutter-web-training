import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Placeholder for Web training. Run `configure_envs_prod.sh` for real mobile config.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'Generate prod Firebase options: sh ./configure_envs_prod.sh',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'prod-placeholder',
    appId: '1:000000000000:web:0000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'flutter-web-training-prod',
  );
}
