import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyClgNDPZb-g4oWPWw_Y0HAOeInxfA6bhhk',
    appId: '1:962335325387:web:59f5f5e3172ff56bf0af4e',
    messagingSenderId: '962335325387',
    projectId: 'web-training-dev',
    authDomain: 'web-training-dev.firebaseapp.com',
    storageBucket: 'web-training-dev.firebasestorage.app',
    measurementId: 'G-1YPT817143',
  );
}