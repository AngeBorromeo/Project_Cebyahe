import 'package:flutter/material.dart';
import 'package:my_animation/startpage.dart';
import 'package:my_animation/loginpage.dart';
import 'package:my_animation/registerpage.dart';
import 'package:my_animation/resetpasswordpage.dart';
import 'package:my_animation/onboardingpage1.dart';
import 'package:my_animation/onboardingpage2.dart';
import 'package:my_animation/onboardingpage3.dart';
import 'package:my_animation/homepage.dart';
import 'package:my_animation/searchpage.dart';
import 'package:my_animation/profile_page.dart';
import 'package:my_animation/about_page.dart';
import 'package:my_animation/schedule_page.dart';
import 'package:my_animation/offline_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CebyaheApp());
}

class CebyaheApp extends StatelessWidget {
  const CebyaheApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StartPage(),
      routes: {
        '/login':         (context) => const LoginPage(),
        '/register':      (context) => const CreateAccountPage(),
        '/reset-password':(context) => const ResetPasswordPage(),
        '/intro1':        (context) => const OnboardingPage(),
        '/intro2':        (context) => const OnboardingPage2(),
        '/intro3':        (context) => const OnboardingPage3(),
        '/home':          (context) => const HomePage(),
        '/search':        (context) => const SearchPage(),
        '/profile':       (context) => const ProfilePage(),
        '/schedule':      (context) => const SchedulePage(),
        '/offline':       (context) => const OfflinePage(),
      },
    );
  }
}