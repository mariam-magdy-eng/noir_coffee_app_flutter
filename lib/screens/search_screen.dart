import 'package:flutter/material.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_back_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/app_card.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/filter_chip_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/recent_search_button.dart';
import 'package:noir_roast_luxury_coffee_app/widgets/search_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final Set<String> selectedFilters = {};
  double price = 12;
  double caffeine = 120;
  String get caffeineLabel {
    if (caffeine == 0) return 'Decaf';
    if (caffeine < 80) return 'Low (${caffeine.round()} mg)';
    if (caffeine < 160) return 'Medium (${caffeine.round()} mg)';
    return 'High (${caffeine.round()} mg)';
  }

  void toggleFilter(String label) {
    setState(() {
      if (selectedFilters.contains(label)) {
        selectedFilters.remove(label);
      } else {
        selectedFilters.add(label);
      }
    });
  }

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
                  children: [
                    AppBackButton(
                      icon: Icons.arrow_back,
                      backgroundColor: Color(0xff1C1917),
                      iconColor: Color(0xffFFFFFF),
                      borderColor: Color(0xff2E2925),
                    ),
                    SizedBox(width: 16),
                    Text(
                      "Search & Filter",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight(600),
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                    Spacer(),
                    Text(
                      "Reset All",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight(500),
                        color: Color(0xffC67C4E),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                SearchButton(
                  text: "Caramel",
                  borderColor: Color(0xffD4AF37),
                  suffixIcon: Icon(Icons.clear, color: Color(0xffA39E93)),
                ),
                SizedBox(height: 24),

                Text(
                  "Recent Searches",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(600),
                    color: Color(0xffFFFFFF),
                  ),
                ),

                SizedBox(height: 8),
                Row(
                  children: [
                    RecentSearchButton(
                      text: "Kyoto Cold Brew",
                      icon: Icon(Icons.history),
                      textColor: Color(0xffA39E93),
                      iconColor: Color(0xffA39E93),
                    ),
                    SizedBox(width: 8),
                    RecentSearchButton(
                      text: "Oat Cortado",
                      icon: Icon(Icons.history),
                      textColor: Color(0xffA39E93),
                      iconColor: Color(0xffA39E93),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                RecentSearchButton(
                  text: "Ethiopian Geisha",
                  icon: Icon(Icons.history),
                  textColor: Color(0xffA39E93),
                  iconColor: Color(0xffA39E93),
                ),
                SizedBox(height: 24),
                AppCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Price Range",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(600),
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                          Text(
                            "Up to \$${price.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight(500),
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 8,
                          activeTrackColor: Color(0xffD98B5F),
                          inactiveTrackColor: Color(0xff26221F),
                          thumbColor: Color(0xffD98B5F),
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: price,
                          min: 4,
                          max: 24,
                          onChanged: (v) => setState(() => price = v),
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            "\$4",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "\$14",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "\$24",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),

                      Divider(),
                      SizedBox(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Caffeine Level",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(600),
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                          Text(
                            caffeineLabel,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight(500),
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 8,
                          activeTrackColor: Color(0xffD98B5F),
                          inactiveTrackColor: Color(0xff26221F),
                          thumbColor: Color(0xffD98B5F),
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: caffeine,
                          min: 0,
                          max: 240,
                          onChanged: (v) => setState(() => caffeine = v),
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Decaf",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "Balanced",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                          Text(
                            "Double Shot",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight(600),
                              color: Color(0xffA39E93),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  "Dietary & Style",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(600),
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    FilterChipButton(
                      text: "Sugar-Free",
                      icon: Icons.check_circle_outline,
                      isSelected: selectedFilters.contains("Sugar-Free"),
                      onTap: () => toggleFilter("Sugar-Free"),
                    ),
                    SizedBox(width: 8),
                    FilterChipButton(
                      text: "Dairy-Free",
                      icon: Icons.check_circle,
                      isSelected: selectedFilters.contains("Dairy-Free"),
                      onTap: () => toggleFilter("Dairy-Free"),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                FilterChipButton(
                  text: "Iced",
                  icon: Icons.ac_unit,
                  isSelected: selectedFilters.contains("Iced"),
                  onTap: () => toggleFilter("Iced"),
                ),
                SizedBox(height: 62),
                AppButton(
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
