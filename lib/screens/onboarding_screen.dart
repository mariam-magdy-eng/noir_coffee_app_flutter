import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/login_screen.dart';
import 'package:flutter_team2_project/widgets/app_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: Image.asset(
                  "assets/images/backgrounds/Full-bleed moody pour-over coffee photography.png",
                ).image,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 40,
                        width: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9999),
                          color: Color.fromARGB(255, 33, 27, 22),
                          border: Border.all(
                            color: Color.fromARGB(255, 70, 57, 46),
                          ),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                              ),
                              child: Container(
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: Color(0xffD4AF37),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),

                            Text(
                              "NOIR ROAST",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight(600),
                                color: Color(0xffFFFFFF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight(500),
                          color: Color(0xffA39E93),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 550),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Crafted to Perfection",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight(700),
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Customize every detail of your daily brew and skip the line",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(400),
                        color: Color(0xffA39E93),
                      ),
                    ),
                  ),

                  SizedBox(height: 24),
                  AppButton(
                    text: "Get Started",
                    color: Color(0xffC67C4E),
                    textColor: Color(0xff0F0E0E),
                    iconData: Icons.arrow_forward,
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
