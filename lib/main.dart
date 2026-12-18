import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'views/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const FypPnyApp());
}

class FypPnyApp extends StatelessWidget {
  const FypPnyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FYP - PNY',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF166534)),
        useMaterial3: true,
      ),
      home: const SplashView(),
    );
  }
}
