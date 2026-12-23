import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/search_screen.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 55,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF1C1917),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2E2925)),
            ),
            child: const TextField(
              textAlignVertical: TextAlignVertical.center,
              style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 14),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                prefixIcon: Icon(
                  Icons.search,
                  size: 18,
                  color: Color(0xFFA39E93),
                ),
                hintText: 'Search single-origin, lattes...',
                hintStyle: TextStyle(color: Color(0xFFA39E93), fontSize: 14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SearchScreen()),
          ),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFC67C4E),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.tune, size: 18, color: Color(0xFF0F0E0E)),
          ),
        ),
      ],
    );
  }
}
