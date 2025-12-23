import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
        apiKey: "AIzaSyBe-mr95UtQKQCcNifHY5duXLRPZ74MaV0",
        authDomain: "e3dad-5odam-ef524.firebaseapp.com",
        projectId: "e3dad-5odam-ef524",
        storageBucket: "e3dad-5odam-ef524.appspot.com",
        messagingSenderId: "938489216629",
        appId: "1:938489216629:web:0d46f0a09fe3d7ee38823c",
        measurementId: "G-028DNR5W9G"
    )
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
