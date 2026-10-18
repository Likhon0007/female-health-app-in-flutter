// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static const String databaseUrl =
      'https://period-tracker-46138-default-rtdb.asia-southeast1.firebasedatabase.app/';

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android: return android;
      case TargetPlatform.iOS: return ios;
      case TargetPlatform.macOS: return macos;
      case TargetPlatform.windows: return windows;
      case TargetPlatform.linux:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for Linux.');
      case TargetPlatform.fuchsia:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for Fuchsia.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDzz4aKn9-7lBPXHSUNAJgFI31-jFssrG8',
    appId: '1:1010914529221:android:aa1e3b76b34691d9a905ac',
    messagingSenderId: '1010914529221',
    projectId: 'period-tracker-46138',
    databaseURL: databaseUrl,
    storageBucket: 'period-tracker-46138.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDzz4aKn9-7lBPXHSUNAJgFI31-jFssrG8',
    appId: 'REPLACE_WITH_YOUR_WEB_APP_ID',
    messagingSenderId: '1010914529221',
    projectId: 'period-tracker-46138',
    authDomain: 'period-tracker-46138.firebaseapp.com',
    databaseURL: databaseUrl,
    storageBucket: 'period-tracker-46138.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: '1010914529221',
    projectId: 'period-tracker-46138',
    databaseURL: databaseUrl,
    storageBucket: 'period-tracker-46138.firebasestorage.app',
    iosBundleId: 'com.example.periodTracker',
  );

  static const FirebaseOptions macos = ios;
  static const FirebaseOptions windows = web;
}