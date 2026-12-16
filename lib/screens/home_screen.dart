import 'package:flutter/material.dart';
import 'package:flutter_team2_project/widgets/homeheader.dart';
import '../model/proudut_model.dart';
import '../widgets/category_chips.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 30),
          child: Column(
            children: [
              const HomeHeader(),
              const SizedBox(height: 24),
              const HomeSearchBar(),
              const SizedBox(height: 24),
              const PromoBanner(),
              const SizedBox(height: 24),
              const CategoryChips(),
              const SizedBox(height: 24),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: favproudct.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) =>
                    ProductCard(product: favproudct[index]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}