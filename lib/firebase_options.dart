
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
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyA__tL3jg-szhSK6ramsCw1XfOSJJGGIjc',
    appId: '1:706757572380:web:72eccff12fb0fe2011ecd9',
    messagingSenderId: '706757572380',
    projectId: 'notes-7340c',
    authDomain: 'notes-7340c.firebaseapp.com',
    storageBucket: 'notes-7340c.firebasestorage.app',
    measurementId: 'G-0NXPKBEBKD',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDUbK3wv-My_xncPqqYHjA-XhueO543xnI',
    appId: '1:706757572380:android:b8127008160d38f911ecd9',
    messagingSenderId: '706757572380',
    projectId: 'notes-7340c',
    storageBucket: 'notes-7340c.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBaJNeapQ0yr7nexeyuwTHwjgx9BrPiZ_A',
    appId: '1:706757572380:ios:added040f4c6299711ecd9',
    messagingSenderId: '706757572380',
    projectId: 'notes-7340c',
    storageBucket: 'notes-7340c.firebasestorage.app',
    androidClientId: '706757572380-4sf741uff7pl7if98ccp7lh2gvslnmls.apps.googleusercontent.com',
    iosClientId: '706757572380-lgf49sf8dd6lg5g66udloa49o9p4gspn.apps.googleusercontent.com',
    iosBundleId: 'com.example.catacutanFf',
  );
}
