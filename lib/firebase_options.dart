import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for android.',
        );
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios.',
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
  );
}