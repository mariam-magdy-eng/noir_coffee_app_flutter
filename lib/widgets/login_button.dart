import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.text,
    this.onTap,
    required this.textColor,
    required this.color,
    this.borderColor,
    required this.image,
  });

  final String text;
  final Color textColor;
  final String image;
  final Color color;
  final Color? borderColor;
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
          border: BoxBorder.all(color: Color(0xff2E2925)),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset(image, width: 15, height: 18),
            SizedBox(width: 8),
            Align(
              alignment: AlignmentGeometry.center,
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight(600),
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
