// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/cart_screen.dart';
import 'package:flutter_team2_project/screens/profile_screen.dart';
import 'package:flutter_team2_project/roastery_screen.dart';
import 'package:flutter_team2_project/Screens/bottom_nav_bar.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BottomNavBar(),
    );
  }
}
