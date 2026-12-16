import 'package:flutter/material.dart';
import 'package:linear_progress_bar/ui/dots_indicator.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
    this.iconData,
    this.onTap,
  });

  final String text;
  final Color color;
  final Color textColor;
  final IconData? iconData;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight(600),
                  color: textColor,
                ),
              ),
            ),

            Icon(iconData, color: Color(0xff0F0E0E)),
          ],
        ),
      ),
    );
  }
}
