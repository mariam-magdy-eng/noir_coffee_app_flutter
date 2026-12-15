import 'package:flutter/material.dart';
import 'package:flutter_team2_project/brew_guide_model.dart';
import 'package:flutter_team2_project/brew_guide_screen.dart';
import 'package:flutter_team2_project/coffee_product_model.dart';
import 'package:flutter_team2_project/roast_beans_screen.dart';


void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RoasteryScreen(),
    );
  }
}

class RoasteryScreen extends StatefulWidget {
  const RoasteryScreen({super.key});

  @override
  State<RoasteryScreen> createState() => _RoasteryScreenState();
}

class _RoasteryScreenState extends State<RoasteryScreen> {
  String pageTitle = "Roast Beans";
  final products = CoffeeProduct.coffeeProducts;
  final guides = BrewGuide.guides;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Roastery & Craft",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "MICRO-LOT",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFD4AF37),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  ChoosePageButton(
                    title: 'Roast Beans',
                    onTap: () {
                      setState(() {
                        pageTitle = "Roast Beans";
                      });
                    },
                    isSelected: pageTitle == "Roast Beans",
                  ),
                  ChoosePageButton(
                    title: 'Brew Guides',
                    onTap: () {
                      setState(() {
                        pageTitle = "Brew Guides";
                      });
                    },
                    isSelected: pageTitle == "Brew Guides",
                  ),
                ],
              ),

              SizedBox(height: 30),
              pageTitle == "Roast Beans"
                  ? RoastBeansScreen(products: products)
                  : BrewGuidesScreen(guides: guides),
            ],
          ),
        ),
      ),
    );
  }
}

class ChoosePageButton extends StatelessWidget {
  const ChoosePageButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.isSelected,
  });
  final String title;
  final VoidCallback onTap;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFC67C4E) : Color(0xFF1C1917),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xFF2E2925)),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.black : Color(0xFFA39E93),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
