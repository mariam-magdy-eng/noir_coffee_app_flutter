import 'package:flutter/material.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({
    super.key,
    required this.text,
    this.iconData,
    this.suffixIcon,
    required this.borderColor,
    this.onTap,
  });
  final String text;
  final IconData? iconData;
  final Color borderColor;
  final Icon? suffixIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Color(0xffD4AF37),
      decoration: InputDecoration(
        fillColor: Color(0xff1C1917),
        filled: true,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderColor),
        ),

        prefixIcon: Icon(iconData ?? Icons.search, color: Color(0xffD4AF37)),
        suffixIcon: suffixIcon,

        hintText: text,
        hintStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight(400),
          color: Color(0xffFFFFFF),
        ),
      ),
    );
  }
}
