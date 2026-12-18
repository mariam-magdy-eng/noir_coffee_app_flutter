import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/cart_screen.dart';
import 'package:flutter_team2_project/screens/favorites_screen.dart';
import 'package:flutter_team2_project/screens/home_screen.dart';
import 'package:flutter_team2_project/screens/profile_screen.dart';
import 'package:flutter_team2_project/screens/roastery_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentindex = 0;
  final List<Widget> screens = [
    HomeScreen(),
    RoasteryScreen(),
    FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentindex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF0F0E0E),
        selectedItemColor: Color(0xffD4AF37),
        unselectedItemColor: Color(0xffE2E2E2),
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        currentIndex: currentindex,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: "Roastery"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
