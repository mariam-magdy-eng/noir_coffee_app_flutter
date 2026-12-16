import 'package:flutter/material.dart';

class CodeButton extends StatelessWidget {
  const CodeButton({
    super.key,
    required this.text,
    required this.textColor,
    required this.backgroundColor,
    this.onTap,
    required this.borderColor,
  });
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 61,
        height: 56,

        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight(600),
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
