import 'package:flutter/material.dart';
import 'package:noir_roast_luxury_coffee_app/login_screen.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_back_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_card.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/code_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/login_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppBackButton(
                    icon: Icons.arrow_back,
                    backgroundColor: Color(0xff1C1917),
                    iconColor: Color(0xffFFFFFF),
                    borderColor: Color(0xff2E2925),
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  ),

                  Text(
                    "NOIR ROAST",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight(600),
                      color: Color(0xffD4AF37),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),

              Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight(700),
                  color: Color(0xffFFFFFF),
                ),
              ),
              SizedBox(height: 4),

              Text(
                "Register your details and verify your mobile number \nto join Reserve.",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(400),
                  color: Color(0xffA39E93),
                ),
              ),

              SizedBox(height: 74),
              Text("Full Name",style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight(500),
                color: Color(0xffA39E93),
              ),),
              SizedBox(height: 8),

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
                  hintText: "Julian Vance",
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xffFFFFFF),
                  ),
                   prefixIcon:  Icon(Icons.person_outline, color: Color(0xffA39E93)),
                ),
              ),

              SizedBox(height: 24),
               Text("Phone Number",style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight(500),
                color: Color(0xffA39E93),
              ),),
              SizedBox(height: 8),
              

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
                  hintText: "+1 (415) 890-3412",
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xffFFFFFF),
                  ),
                   prefixIcon:  Icon(Icons.call, color: Color(0xffA39E93)),
                ),
              ),

              SizedBox(height: 20),

              AppCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Verification Code",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight(600),
                                  color: Color(0xffFFFFFF),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "Enter the 4-digit SMS code",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight(400),
                                  color: Color(0xffA39E93),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Image.asset("assets/Text.png", width: 20, height: 20),
                      ],
                    ),
                    SizedBox(height: 16),

                    Row(
                      children: [
                        CodeButton(
                          text: "4",
                          textColor: Color(0xffFFFFFF),
                          backgroundColor: Color(0xff26221F),
                          borderColor: Color(0xff2E2925),
                        ),
                        SizedBox(width: 16),
                        CodeButton(
                          text: "8",
                          textColor: Color(0xffFFFFFF),
                          backgroundColor: Color(0xff26221F),
                          borderColor: Color(0xff2E2925),
                        ),
                        SizedBox(width: 16),
                        CodeButton(
                          text: "•",
                          textColor: Color(0xffFFFFFF),
                          backgroundColor: Color(0xff26221F),
                          borderColor: Color(0xffD4AF37),
                        ),
                        SizedBox(width: 16),
                        CodeButton(
                          text: "•",
                          textColor: Color(0xffFFFFFF),
                          backgroundColor: Color(0xff26221F),
                          borderColor: Color(0xff2E2925),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          "Expires in 01:45",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight(500),
                            color: Color(0xffA39E93),
                          ),
                        ),
                        SizedBox(width: 120),

                        Text(
                          "Resend Code",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight(500),
                            color: Color(0xffC67C4E),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              AppButton(
                text: "Verify & Continue",
                color: Color(0xffC67C4E),
                textColor: Color(0xff0F0E0E),
                /* onTap: () {
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>), (e)=>false);
                },*/
              ),

              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already a member?",
                    style: TextStyle(fontSize: 14, color: Color(0xffA39E93)),
                  ),

                  InkWell(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (e) => false,
                      );
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight(500),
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
    );
  }
}
