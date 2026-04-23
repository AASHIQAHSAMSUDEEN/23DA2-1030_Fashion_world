import 'package:fashion_world/screens/auth/intro_screen.dart';
import 'package:flutter/material.dart';
import 'utils/constants.dart';

void main() {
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