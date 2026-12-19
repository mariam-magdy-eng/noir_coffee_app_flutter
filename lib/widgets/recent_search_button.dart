import 'package:flutter/material.dart';

class RecentSearchButton extends StatelessWidget {
  const RecentSearchButton({
    super.key,
    required this.text,
    required this.icon,
    required this.textColor,
    required this.iconColor,
  });
  final String text;
  final Icon icon;
  final Color textColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9999),
        color: Color(0xff2E2925),
        border: Border.all(color: Color(0xff1C1917)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon.icon, color: iconColor),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight(500),
              color: Color(0xffA39E93),
            ),
          ),
        ],
      ),
    );
  }
}
