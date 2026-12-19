import 'package:flutter/material.dart';

class InformationFeild extends StatelessWidget {
  const InformationFeild({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    required this.iconDataColor,
  });

  final String hintText;

  final IconData prefixIcon;

  final Color iconDataColor;

  final IconData? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: true,
      cursorColor: Color(0xffE2E2E2),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff2E2925)),
          borderRadius: BorderRadius.circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff2E2925)),
          borderRadius: BorderRadius.circular(16),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight(500),
          color: Color(0xffA39E93),
        ),
        prefixIcon: Icon(prefixIcon),
        iconColor: Color(0xffA39E93),

        suffixIcon: Icon(suffixIcon),
      ),
    );
  }
}
