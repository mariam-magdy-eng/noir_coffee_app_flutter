import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/proudut_model.dart';

class DrinkCustomizationScreen extends StatefulWidget {
  const DrinkCustomizationScreen({super.key, required this.product});
  final ProudctModel product;
  @override
  State<DrinkCustomizationScreen> createState() =>
      _DrinkCustomizationScreenState();
}

class _DrinkCustomizationScreenState extends State<DrinkCustomizationScreen> {
  double sweetness = 0.5;
  String selectedSize = 'M';
  String selectedMilk = 'Oat';
  bool extraShot = false;
  bool vanillaSyrup = false;

  double get totalPrice {
    double price = 7.0;
    if (selectedSize == 'S') {
      price -= 1.0;
    } else if (selectedSize == 'L') {
      price += 1.0;
    }

    if (extraShot) {
      price += 1.0;
    }
    if (vanillaSyrup) {
      price += 0.5;
    }
    return price;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  height: 280,
                  widget.product.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xFF2E2925),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Color(0xFF2E2925)),
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color(0xFF2E2925),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Color(0xFF2E2925)),
                        ),
                        child: Icon(
                          Icons.favorite,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.titel,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF1C1917),
                          border: Border.all(color: Color(0xFF2E2925)),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              color: Color(0xFFD4AF37),
                              size: 13,
                            ),
                            SizedBox(width: 3),
                            Text(
                              "${widget.product.rating}",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 3),
                            Text(
                              "(320)",
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFA39E93),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),
                  Text(
                    "Double ristretto pulled over steamed microfoam, finished with house-scorched Madagascar vanilla caramel.",
                    style: TextStyle(color: Color(0xFFA39E93)),
                  ),
                  SizedBox(height: 24),
                  Text(
                    "size",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedSize = "S";
                            });
                          },
                          child: SizeCard(
                            size: "S",
                            isSelected: selectedSize == "S",
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedSize = "M";
                            });
                          },
                          child: SizeCard(
                            size: "M",
                            isSelected: selectedSize == "M",
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedSize = "L";
                            });
                          },
                          child: SizeCard(
                            size: "L",
                            isSelected: selectedSize == "L",
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text(
                    "Milk Selection",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedMilk = "Whole";
                            });
                          },
                          child: MilkSelectionCard(
                            name: "Whole",
                            icon: Icons.water_drop_outlined,
                            isSelected: selectedMilk == "Whole",
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedMilk = "Oat";
                            });
                          },
                          child: MilkSelectionCard(
                            name: "Oat",
                            icon: Icons.eco,
                            isSelected: selectedMilk == "Oat",
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedMilk = "Almond";
                            });
                          },
                          child: MilkSelectionCard(
                            name: "Almond",
                            icon: Icons.spa_outlined,
                            isSelected: selectedMilk == "Almond",
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF1C1917),
                      border: Border.all(color: Color(0xFF2E2925)),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Sweetness Level",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "${(sweetness * 100).toStringAsFixed(0)}%",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFFD4AF37),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Slider(
                          value: sweetness,
                          onChanged: (value) {
                            setState(() {
                              sweetness = value;
                            });
                          },
                          activeColor: Color(0xFFC67C4E),
                          inactiveColor: Color(0xFFA39E93),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "Unsweetened",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFA39E93),
                              ),
                            ),
                            Text(
                              "Classic",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFA39E93),
                              ),
                            ),
                            Text(
                              "Rich",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFA39E93),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    "Add-ons",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  AddOptionCard(
                    option: "Extra Espresso Shot",
                    price: 1,
                    isSelected: extraShot,
                    onChanged: (value) {
                      setState(() {
                        extraShot = value ?? false;
                      });
                    },
                  ),
                  SizedBox(height: 8),
                  AddOptionCard(
                    option: "Vanilla Syrup",
                    price: 0.5,
                    isSelected: vanillaSyrup,
                    onChanged: (value) {
                      setState(() {
                        vanillaSyrup = value ?? false;
                      });
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            BottomBar(totalPrice: totalPrice),
          ],
        ),
      ),
    );
  }
}

class BottomBar extends StatelessWidget {
  const BottomBar({super.key, required this.totalPrice});
  final double totalPrice;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Color(0xE51C1917),
        border: Border.all(color: Color(0xFF2E2925)),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                "TOTAL PRICE",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFA39E93),
                ),
              ),
              Text(
                "\$${totalPrice.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(width: 24),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Color(0xFFC67C4E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 16),
                  SizedBox(width: 6),
                  Text(
                    "Add to Cart",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AddOptionCard extends StatelessWidget {
  const AddOptionCard({
    super.key,
    required this.option,
    required this.price,
    required this.isSelected,
    required this.onChanged,
  });
  final String option;
  final double price;
  final bool isSelected;
  final ValueChanged<bool?> onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Color(0xFF1C1917),
        border: Border.all(color: Color(0xFF2E2925)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Checkbox(
            value: isSelected,
            onChanged: onChanged,
            activeColor: const Color(0xFFC67C4E),
          ),
          Text(option, style: TextStyle(fontSize: 16, color: Colors.white)),
          Spacer(),
          Text(
            "+\$${price.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFFD4AF37),
            ),
          ),
        ],
      ),
    );
  }
}

class MilkSelectionCard extends StatelessWidget {
  const MilkSelectionCard({
    super.key,
    required this.name,
    required this.icon,
    required this.isSelected,
  });
  final String name;
  final IconData icon;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Color(0xFF1C1917),
        border: Border.all(
          color: isSelected ? Color(0xFFD4AF37) : Color(0xFF2E2925),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isSelected ? Color(0xFFD4AF37) : Color(0xFFA39E93),
            size: 18,
          ),
          Text(
            name,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFFA39E93),
            ),
          ),
        ],
      ),
    );
  }
}

class SizeCard extends StatelessWidget {
  const SizeCard({super.key, required this.size, required this.isSelected});
  final String size;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Color(0xFF1C1917),
        border: Border.all(
          color: isSelected ? Color(0xFFD4AF37) : Color(0xFF2E2925),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        size,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Color(0xFFA39E93),
        ),
      ),
    );
  }
}
