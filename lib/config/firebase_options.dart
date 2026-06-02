import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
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
    apiKey: 'AIzaSyAXDG9hOqocT-6SyEztZn-9pfdXvH3jSgM',
    appId: '1:502972611918:web:4b39ea0c1d47f8ce03f21f',
    messagingSenderId: '502972611918',
    projectId: 'netfood-bd',
    authDomain: 'netfood-bd.firebaseapp.com',
    storageBucket: 'netfood-bd.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCCCBiZFZPi-78e6ZwY4IrgR2OZUn2UaXU',
    appId: '1:502972611918:android:7e1c6c56777d3cc603f21f',
    messagingSenderId: '502972611918',
    projectId: 'netfood-bd',
    storageBucket: 'netfood-bd.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAEdniupGvbbraAtjubzQoXOknw0m0w6Q0',
    appId: '1:502972611918:ios:32814a5fe645276b03f21f',
    messagingSenderId: '502972611918',
    projectId: 'netfood-bd',
    storageBucket: 'netfood-bd.firebasestorage.app',
    iosBundleId: 'com.example.meuApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAEdniupGvbbraAtjubzQoXOknw0m0w6Q0',
    appId: '1:502972611918:ios:32814a5fe645276b03f21f',
    messagingSenderId: '502972611918',
    projectId: 'netfood-bd',
    storageBucket: 'netfood-bd.firebasestorage.app',
    iosBundleId: 'com.example.meuApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAXDG9hOqocT-6SyEztZn-9pfdXvH3jSgM',
    appId: '1:502972611918:web:86097f01e3e597ec03f21f',
    messagingSenderId: '502972611918',
    projectId: 'netfood-bd',
    authDomain: 'netfood-bd.firebaseapp.com',
    storageBucket: 'netfood-bd.firebasestorage.app',
  );
}
