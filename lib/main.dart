import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'utils/constants.dart';
import 'screens/auth/intro_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const FashionWorldApp());
}

class FashionWorldApp extends StatelessWidget {
  const FashionWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Fashion World',

      theme: ThemeData(
        primaryColor: AppColors.button,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Poppins',
      ),

      home: const IntroScreen(),
    );
  }
}
