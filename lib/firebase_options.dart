import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyADIx4RJmFJdWZY66U2SYE1XdmIoc5l2R0',
    appId: '1:121217432818:web:8aa4d6e586834919a8a46b',
    messagingSenderId: '121217432818',
    projectId: 'test-db0dd',
    authDomain: 'test-db0dd.firebaseapp.com',
    databaseURL: 'https://test-db0dd-default-rtdb.firebaseio.com',
    storageBucket: 'test-db0dd.firebasestorage.app',
    measurementId: 'G-RMZBZ2MRZV',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDR13JtfOia5IeNMd3WdV34EGrrsqYqb6E',
    appId: '1:121217432818:android:0b1e6f0bba94072da8a46b',
    messagingSenderId: '121217432818',
    projectId: 'test-db0dd',
    databaseURL: 'https://test-db0dd-default-rtdb.firebaseio.com',
    storageBucket: 'test-db0dd.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyADIx4RJmFJdWZY66U2SYE1XdmIoc5l2R0',
    appId: '1:121217432818:web:f93aa89a61de73a0a8a46b',
    messagingSenderId: '121217432818',
    projectId: 'test-db0dd',
    authDomain: 'test-db0dd.firebaseapp.com',
    databaseURL: 'https://test-db0dd-default-rtdb.firebaseio.com',
    storageBucket: 'test-db0dd.firebasestorage.app',
    measurementId: 'G-SP0PWR02VG',
  );
}
