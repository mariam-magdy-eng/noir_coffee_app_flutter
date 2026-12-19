import 'package:flutter/material.dart';

class VerificationButton extends StatelessWidget {
  const VerificationButton({
    super.key,
    required this.text,
    required this.hint,
    required this.textColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    this.onTap,
  });
  final String text;
  final String hint;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 61,
        height: 56,
        child: TextFormField(
          textAlign: TextAlign.center,
          style: TextStyle(color: textColor),
          decoration: InputDecoration(
            filled: true,
            fillColor: backgroundColor,
            hintText: hint,
            hintStyle: TextStyle(color: textColor),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
              borderRadius: BorderRadius.circular(16),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: focusedBorderColor),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }
}
