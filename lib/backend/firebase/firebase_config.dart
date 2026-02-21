import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDCVQQ0_zN6DWJXlnSXn1Y9Nz5-riDT1ik",
            authDomain: "zuriya-7d3d7.firebaseapp.com",
            projectId: "zuriya-7d3d7",
            storageBucket: "zuriya-7d3d7.firebasestorage.app",
            messagingSenderId: "578827925550",
            appId: "1:578827925550:web:b15ebde3f0caca7cce47bf"));
  } else {
    await Firebase.initializeApp();
  }
}
