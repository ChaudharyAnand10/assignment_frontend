
// import 'package:assignment/features/auth/presentation/screens/signup_screens.dart';
// import 'package:assignment/features/dashboard/dashboard_screen.dart';
// import 'package:assignment/features/dashboard/interests_screen.dart';
// import 'package:assignment/screens/success_Screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';


// void main() {
//   runApp(const FilmyJunctionApp());
// }

// class FilmyJunctionApp extends StatelessWidget {
//   const FilmyJunctionApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Filmy Junction',
//       theme: ThemeData(
//         brightness: Brightness.dark,
//         scaffoldBackgroundColor: const Color(0xFF0B0B0B),
//         fontFamily: 'Roboto',
//         useMaterial3: true,
//       ),
//       home: SignupScreen(),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'features/auth/presentation/screens/login_screen.dart';
import 'features/dashboard/interests_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const storage = FlutterSecureStorage();

  // Secure Storage se token read karo
  final token = await storage.read(key: 'auth_token');

  runApp(MyApp(
    isLoggedIn: token != null && token.isNotEmpty,
  ));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({
    super.key,
    required this.isLoggedIn,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      home: isLoggedIn
          ? const InterestsScreen()
          : const LoginPage(),
    );
  }
}