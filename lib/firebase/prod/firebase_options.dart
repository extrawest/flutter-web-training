import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
      apiKey: "AIzaSyCcV1iRBgREKNjnxMJAqWkOxzhVZZ9zRL8",
      authDomain: "web-training-prod.firebaseapp.com",
      projectId: "web-training-prod",
      storageBucket: "web-training-prod.firebasestorage.app",
      messagingSenderId: "428926696063",
      appId: "1:428926696063:web:c4df762aa162decd519d4a",
      measurementId: "G-DPXV63PCK0"
  );
}