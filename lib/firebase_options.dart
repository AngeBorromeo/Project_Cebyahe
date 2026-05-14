import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('This platform is not supported.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBrgIF8KeEFB-v4qjiuGyhfOZJ-5UwGA4k',
    appId: '1:899058216423:web:e466f121e1db3d31546142',
    messagingSenderId: '899058216423',
    projectId: 'cebyahe',
    authDomain: 'cebyahe.firebaseapp.com',
    storageBucket: 'cebyahe.firebasestorage.app',
    measurementId: 'G-5PMYW45YXK',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBrgIF8KeEFB-v4qjiuGyhfOZJ-5UwGA4k',
    appId: '1:899058216423:web:e466f121e1db3d31546142',
    messagingSenderId: '899058216423',
    projectId: 'cebyahe',
    storageBucket: 'cebyahe.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBrgIF8KeEFB-v4qjiuGyhfOZJ-5UwGA4k',
    appId: '1:899058216423:web:e466f121e1db3d31546142',
    messagingSenderId: '899058216423',
    projectId: 'cebyahe',
    storageBucket: 'cebyahe.firebasestorage.app',
    iosClientId: '',
    iosBundleId: '',
  );
}