import 'package:flutter/material.dart';
import 'package:flutter_team2_project/widgets/app_back_button.dart';
import 'package:flutter_team2_project/widgets/app_button.dart';
import 'package:flutter_team2_project/widgets/app_card.dart';
import 'package:flutter_team2_project/widgets/filter_chip_button.dart';
import 'package:flutter_team2_project/widgets/recent_search_button.dart';
import 'package:flutter_team2_project/widgets/search_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  double price = 12;
  double caffeine = 1;
  String selectedRecent = "";
  bool sugarFree = false;
  bool dairyFree = true;
  bool iced = true;

  String caffeineText() {
    if (caffeine == 0) return "Decaf (0 mg)";
    if (caffeine == 1) return "Medium (120 mg)";
    return "High (200 mg)";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppBackButton(
                      icon: Icons.arrow_back,
                      onTap: () => Navigator.pop(context),
                      backgroundColor: const Color(0xff1C1917),
                      iconColor: const Color(0xffFFFFFF),
                      borderColor: const Color(0xff2E2925),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      "Search & Filter",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          price = 12;
                          caffeine = 1;
                          selectedRecent = "";
                          sugarFree = false;
                          dairyFree = false;
                          iced = false;
                        });
                      },
                      child: const Text(
                        "Reset All",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffC67C4E),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const SearchButton(
                  text: "Caramel",
                  borderColor: Color(0xffD4AF37),
                  suffixIcon: Icon(Icons.clear, color: Color(0xffA39E93)),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Recent Searches",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    RecentSearchButton(
                      text: "Kyoto Cold Brew",
                      icon: const Icon(Icons.history),
                      textColor: const Color(0xffA39E93),
                      iconColor: const Color(0xffA39E93),
                      isSelected: selectedRecent == "Kyoto Cold Brew",
                      onTap: () =>
                          setState(() => selectedRecent = "Kyoto Cold Brew"),
                    ),
                    RecentSearchButton(
                      text: "Oat Cortado",
                      icon: const Icon(Icons.history),
                      textColor: const Color(0xffA39E93),
                      iconColor: const Color(0xffA39E93),
                      isSelected: selectedRecent == "Oat Cortado",
                      onTap: () =>
                          setState(() => selectedRecent = "Oat Cortado"),
                    ),
                    RecentSearchButton(
                      text: "Ethiopian Geisha",
                      icon: const Icon(Icons.history),
                      textColor: const Color(0xffA39E93),
                      iconColor: const Color(0xffA39E93),
                      isSelected: selectedRecent == "Ethiopian Geisha",
                      onTap: () =>
                          setState(() => selectedRecent = "Ethiopian Geisha"),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                AppCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Price Range",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                          Text(
                            "Up to \$${price.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: price,
                        min: 4,
                        max: 24,
                        activeColor: const Color(0xffC67C4E),
                        inactiveColor: const Color(0xff26221F),
                        onChanged: (value) {
                          setState(() {
                            price = value;
                          });
                        },
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "\$4",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "\$14",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "\$24",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Divider(color: Color(0xff2E2925)),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Caffeine Level",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                          Text(
                            caffeineText(),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: caffeine,
                        min: 0,
                        max: 2,
                        divisions: 2,
                        activeColor: const Color(0xffC67C4E),
                        inactiveColor: const Color(0xff26221F),
                        onChanged: (value) {
                          setState(() {
                            caffeine = value;
                          });
                        },
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Decaf",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "Balanced",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "Double Shot",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffA39E93),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Dietary & Style",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChipButton(
                      text: "Sugar-Free",
                      icon: sugarFree
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      isSelected: sugarFree,
                      onTap: () => setState(() => sugarFree = !sugarFree),
                    ),
                    FilterChipButton(
                      text: "Dairy-Free",
                      icon: dairyFree
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      isSelected: dairyFree,
                      onTap: () => setState(() => dairyFree = !dairyFree),
                    ),
                    FilterChipButton(
                      text: "Iced",
                      icon: Icons.ac_unit,
                      isSelected: iced,
                      onTap: () => setState(() => iced = !iced),
                    ),
                  ],
                ),
                const SizedBox(height: 62),
                const AppButton(
                  text: "Show 14 Results",
                  color: Color(0xffC67C4E),
                  textColor: Color(0xff0F0E0E),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
