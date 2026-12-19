import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF1A1817),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Color(0xFF2A2725)),
      ),
      child: child,
    );
  }
}
