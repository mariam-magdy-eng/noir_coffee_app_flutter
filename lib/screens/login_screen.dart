import 'package:flutter/material.dart';
import 'package:noir_roast_luxury_coffee_app/signup_screen.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/login_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Image.asset("assets/Background+Border.png"),
                  SizedBox(width: 8),
                  Text(
                    "NOIR ROAST",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight(500),
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight(700),
                  color: Color(0xffFFFFFF),
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Sign in to access your reserve brews and \nsaved orders.",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(400),
                  color: Color(0xffA39E93),
                ),
              ),
              SizedBox(height: 106),

              TextFormField(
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
                  labelText: "Email",
                  hintStyle: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight(500),
                    color: Color(0xffA39E93),
                  ),
                ),
              ),
              SizedBox(height: 24),
              TextFormField(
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
                  labelText: "Password",
                  hintStyle: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight(500),
                    color: Color(0xffA39E93),
                  ),
                  suffixIcon: Icon(
                    Icons.visibility_off,
                    color: Color(0xffA39E93),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,

                child: Text(
                  "Forgot Password?",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight(500),
                    color: Color(0xffC67C4E),
                  ),
                ),
              ),

              SizedBox(height: 18),

              AppButton(
                text: "Login",
                color: Color(0xffC67C4E),
                textColor: Color(0xff0F0E0E),
                onTap: () {},
              ),
              SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: Divider(color: Color(0xff2E2925), thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "or continue with",
                      style: TextStyle(fontSize: 14, color: Color(0xffA39E93)),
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
                      image: "assets/Vector.png",
                      borderColor: Color(0xff1C1917),
                    ),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    child: LoginButton(
                      text: "Apple",
                      textColor: Color(0xffFFFFFF),
                      color: Color(0xff2E2925),
                      image: "assets/Vector (1).png",
                      borderColor: Color(0xff1C1917),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      "\tSignup",
                      style: TextStyle(
                        fontWeight: FontWeight(600),
                        color: Color(0xffC67C4E),
                      ),
                    ),
                  ),
                ],
              ),

              Spacer(),
              Center(
                child: Text(
                  "Continue as Guest",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight(600),
                    color: Color(0xffA39E93),
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xff3D3631),
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
