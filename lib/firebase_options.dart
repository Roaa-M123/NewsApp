import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      default:
        throw UnsupportedError(
          'Firebase is not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAZtNyrjuQRu9LO1DruG8jLy2ZTp5iiuhk',
    appId: '1:466181063253:android:006c7443a4614429bc8adc',
    messagingSenderId: '466181063253',
    projectId: 'news-app-ae045',
    storageBucket: 'news-app-ae045.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBhNxq_SdqzhXLHVEzSv7wFh806GmMLANE',
    appId: '1:466181063253:web:931895472b084bf9bc8adc',
    messagingSenderId: '466181063253',
    projectId: 'news-app-ae045',
    authDomain: 'news-app-ae045.firebaseapp.com',
    storageBucket: 'news-app-ae045.firebasestorage.app',
    measurementId: 'G-J96E67ZL6B',
  );
}