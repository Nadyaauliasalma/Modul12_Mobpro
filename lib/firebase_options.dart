import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web not supported');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBT89nBcNcUoskcZFEDrkVDXAbKfkphC3g',
    appId: '1:935194806790:android:4aec124e9d7f5d2b591187',
    messagingSenderId: '935194806790',
    projectId: 'modul12firebase',
    storageBucket: 'modul12firebase.firebasestorage.app',
  );
}
