import 'package:flutter/material.dart';

class CategoryChips extends StatefulWidget {
  const CategoryChips({super.key});

  @override
  State<CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  int selectedIndex = 0;

  final categories = const [
    'Espresso',
    'Signature Latte',
    'Cold Brew',
    'Category 4',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selected = index == selectedIndex;
          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Color(selected ? 0xFFC67C4E : 0xFF1C1917),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Color(selected ? 0xFFC67C4E : 0xFF2E2925),
                ),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: Color(selected ? 0xFF0F0E0E : 0xFFA39E93),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}