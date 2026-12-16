import 'package:flutter/material.dart';
import 'package:flutter_team2_project/roastery_screen.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RoasteryScreen(),
    );
  }
}