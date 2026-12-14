import 'package:flutter/material.dart';

class QrCard extends StatelessWidget {
  const QrCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(24),
        
        border: Border.all(color: const Color(0xFF2E2925)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.asset('assets/Img - QR Code for order #NR-849.png', width: 160, height: 160),
          ),
          const SizedBox(height: 16),
          const Text(
            'Scan at Reserve Counter',
            style: TextStyle(
              color: Color(0xFFFFFFFF),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Downtown Flagship • Barista Pick-up',
            style: TextStyle(color: Color(0xFFA39E93), fontSize: 14),
          ),
        ],
      ),
    );
  }
}