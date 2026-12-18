import 'package:flutter/material.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:flutter_team2_project/screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    nextPage();
    super.initState();
  }

  void nextPage() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
        (e) => false,
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset(
              "assets/images/backgrounds/Background roasted coffee beans texture.png",
            ).image,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Image.asset("assets/icons/Custom Gold Emblem Logo.png"),
                  SizedBox(height: 24),
                  Text(
                    "NOIR ROAST",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight(700),
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "RESERVE ROASTERY",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight(600),
                      color: Color(0xffD4AF37),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 48,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 163),
                    child: LinearProgressBar(
                      maxSteps: 4,
                      progressType: ProgressType.linear,
                      currentStep: 2,
                      progressColor: const Color(0xffD4AF37),
                      backgroundColor: const Color(0xff2E2925),
                      borderRadius: BorderRadius.circular(10),
                      minHeight: 3,
                    ),
                  ),
                  SizedBox(height: 18),
                  Text(
                    "Single-Origin • Small Batch",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffA39E93),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
