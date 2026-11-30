
import 'package:assignment/features/auth/presentation/screens/signup_screens.dart';
import 'package:assignment/features/dashboard/dashboard_screen.dart';
import 'package:assignment/features/dashboard/interests_screen.dart';
import 'package:assignment/screens/success_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void main() {
  runApp(const FilmyJunctionApp());
}

class FilmyJunctionApp extends StatelessWidget {
  const FilmyJunctionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Filmy Junction',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B0B),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: SignupScreen(),
    );
  }
}
