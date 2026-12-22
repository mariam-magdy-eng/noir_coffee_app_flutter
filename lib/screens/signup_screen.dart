import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/bottom_nav_bar.dart';
import 'package:flutter_team2_project/widgets/app_back_button.dart';
import 'package:flutter_team2_project/widgets/app_button.dart';
import 'package:flutter_team2_project/widgets/information_feild.dart';
import 'package:flutter_team2_project/widgets/login_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBackButton(
                      icon: Icons.arrow_back,
                      backgroundColor: Color(0xff1C1917),
                      iconColor: Color(0xffFFFFFF),
                      borderColor: Color(0xff2E2925),
                      onTap: () => Navigator.pop(context),
                    ),
                    Text(
                      "NOIR ROAST",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Sign up to access your reserve brews and \nsaved orders.",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffA39E93),
                  ),
                ),
                SizedBox(height: 36),

                Text(
                  "Full Name",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffA39E93),
                  ),
                ),
                SizedBox(height: 8),
                InformationFeild(
                  hintText: "Julian Vance",
                  prefixIcon: Icons.person_outlined,
                  iconDataColor: Color(0xffA39E93),
                ),
                SizedBox(height: 20),

                Text(
                  "Email",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffA39E93),
                  ),
                ),
                SizedBox(height: 8),
                InformationFeild(
                  hintText: "julian@noirroast.com",
                  prefixIcon: Icons.mail_outline,
                  iconDataColor: Color(0xffA39E93),
                ),
                SizedBox(height: 20),

                Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffA39E93),
                  ),
                ),
                SizedBox(height: 8),
                InformationFeild(
                  hintText: "Enter your password",
                  prefixIcon: Icons.lock_outline,
                  iconDataColor: Color(0xffA39E93),
                  suffixIcon: Icons.visibility_off_outlined,
                ),
                SizedBox(height: 20),

                Text(
                  "Confirm Password",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffA39E93),
                  ),
                ),
                SizedBox(height: 8),
                InformationFeild(
                  hintText: "Re-enter your password",
                  prefixIcon: Icons.lock_outline,
                  iconDataColor: Color(0xffA39E93),
                  suffixIcon: Icons.visibility_off_outlined,
                ),
                SizedBox(height: 28),

                AppButton(
                  text: "Sign Up",
                  color: Color(0xffC67C4E),
                  textColor: Color(0xff0F0E0E),
                  onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => BottomNavBar()),
                    (route) => false,
                  ),
                ),
                SizedBox(height: 28),

                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Color(0xff2E2925), thickness: 1),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "or continue with",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xffA39E93),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Color(0xff2E2925), thickness: 1),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: LoginButton(
                        text: "Google",
                        textColor: Color(0xffFFFFFF),
                        color: Color(0xff2E2925),
                        image: "assets/icons/Vector.png",
                        borderColor: Color(0xff1C1917),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: LoginButton(
                        text: "Apple",
                        textColor: Color(0xffFFFFFF),
                        color: Color(0xff2E2925),
                        image: "assets/icons/Vector (1).png",
                        borderColor: Color(0xff1C1917),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                    SizedBox(width: 6),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xffC67C4E),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
