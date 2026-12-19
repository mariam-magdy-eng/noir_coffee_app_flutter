import 'package:flutter/material.dart';
import 'package:flutter_team2_project/widgets/app_back_button.dart';
import 'package:flutter_team2_project/widgets/app_button.dart';
import 'package:flutter_team2_project/widgets/app_card.dart';
import 'package:flutter_team2_project/widgets/filter_chip_button.dart';
import 'package:flutter_team2_project/widgets/recent_search_button.dart';
import 'package:flutter_team2_project/widgets/search_button.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                            "Up to \$12.00",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight(500),
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),
                      Container(
                        height: 8,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xff26221F),
                          borderRadius: BorderRadius.circular(9999),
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
                            "Medium (120 mg)",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight(500),
                              color: Color(0xffD4AF37),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: 8,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xff26221F),
                          borderRadius: BorderRadius.circular(9999),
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
                      isSelected: false,
                    ),
                    SizedBox(width: 8),
                    FilterChipButton(
                      text: "Dairy-Free",
                      icon: Icons.check_circle,
                      isSelected: true,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                FilterChipButton(
                  text: "Iced",
                  icon: Icons.ac_unit,
                  isSelected: true,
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
