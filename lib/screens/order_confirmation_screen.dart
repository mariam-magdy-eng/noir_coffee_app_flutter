import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/bottom_nav_bar.dart';
import 'package:flutter_team2_project/widgets/qr_card.dart';
import 'package:flutter_team2_project/widgets/status_card.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              children: [
                Center(child: Image.asset("assets/icons/Overlay+Border.png")),
                const SizedBox(height: 8),
                Text(
                  "Order Confirmed",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                const SizedBox(height: 8),
                const Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFA39E93),
                    ),
                    children: [
                      TextSpan(text: 'Order '),
                      TextSpan(
                        text: '#NR-849',
                        style: TextStyle(color: Color(0xFFD4AF37)),
                      ),
                      TextSpan(text: ' • Ready in 10 mins'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const QrCard(),
                const SizedBox(height: 24),
                const StatusCard(),
                const SizedBox(height: 24),
                InkWell(
                  onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => BottomNavBar()),
                    (route) => false,
                  ),
                  child: Text("Return to Home"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
