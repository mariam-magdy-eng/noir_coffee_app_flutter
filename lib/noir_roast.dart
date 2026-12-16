import 'package:flutter/material.dart';
import 'package:noir_roast_luxury_coffee_app/login_screen.dart';
import 'package:noir_roast_luxury_coffee_app/onboarding_screen.dart';
import 'package:noir_roast_luxury_coffee_app/search_screen.dart';
import 'package:noir_roast_luxury_coffee_app/signup_screen.dart';
import 'package:noir_roast_luxury_coffee_app/splash_screen.dart';

class NoirRoast extends StatelessWidget {
  const NoirRoast({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: SearchScreen(),
    );
  }
}
