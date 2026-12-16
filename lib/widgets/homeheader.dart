import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning, Julian',
              style: TextStyle(fontSize: 14, color: Color(0xFFA39E93)),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: Color(0xFFD4AF37),
                ),
                SizedBox(width: 6),
                Text(
                  'Downtown Flagship ▾',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF1C1917),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF2E2925)),
          ),
          child: const Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_none,
                size: 22,
                color: Color(0xFFFFFFFF),
              ),
              Positioned(
                top: 10,
                right: 11,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: Color(0xFFD4AF37),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}