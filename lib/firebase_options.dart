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
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyC9JYui004pxawBY725xRrjMUIBRoIytxc",
    authDomain: "tma3084-lab7.firebaseapp.com",
    projectId: "tma3084-lab7",
    storageBucket: "tma3084-lab7.firebasestorage.app",
    messagingSenderId: "194535140693",
    appId: "1:194535140693:web:1a1d535e85d76cf39a13dc",
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'PASTE_YOUR_API_KEY_HERE',
    appId: 'PASTE_YOUR_APP_ID_HERE',
    messagingSenderId: 'PASTE_YOUR_MESSAGING_SENDER_ID_HERE',
    projectId: 'PASTE_YOUR_PROJECT_ID_HERE',
    storageBucket: 'PASTE_YOUR_STORAGE_BUCKET_HERE',
  );
}
