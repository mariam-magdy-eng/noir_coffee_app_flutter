// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/cart_screen.dart';
import 'package:flutter_team2_project/screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CartScreen());
  }
}
