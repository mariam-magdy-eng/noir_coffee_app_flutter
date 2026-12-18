import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/login_screen.dart';
import 'package:flutter_team2_project/screens/onboarding_screen.dart';
import 'package:flutter_team2_project/screens/search_screen.dart';
import 'package:flutter_team2_project/screens/signup_screen.dart';
import 'package:flutter_team2_project/screens/splash_screen.dart';

class NoirRoast extends StatelessWidget {
  const NoirRoast({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: (SplashScreen()),
    );
  }
}
