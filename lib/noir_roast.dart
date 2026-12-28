import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/splash_screen.dart';

class NoirRoast extends StatelessWidget {
  const NoirRoast({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noir Roast',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: (SplashScreen()),
    );
  }
}
