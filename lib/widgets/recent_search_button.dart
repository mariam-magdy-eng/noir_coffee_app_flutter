import 'package:flutter/material.dart';

class RecentSearchButton extends StatelessWidget {
  const RecentSearchButton({
    super.key,
    required this.text,
    required this.icon,
    required this.textColor,
    required this.iconColor,
    this.isSelected = false,
    this.onTap,
  });

  final String text;
  final Icon icon;
  final Color textColor;
  final Color iconColor;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xffD4AF37);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9999),
          color: isSelected ? const Color(0xff2E2218) : const Color(0xff1C1917),
          border: Border.all(
            color: isSelected ? gold : const Color(0xff2E2925),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon.icon, size: 16, color: isSelected ? gold : iconColor),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}