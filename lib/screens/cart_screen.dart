import 'package:flutter/material.dart';
import 'package:flutter_team2_project/widgets/cart/cart_item_card.dart';
import 'package:flutter_team2_project/widgets/checkout/gold_button.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';
import 'package:flutter_team2_project/widgets/cart/order_summary_card.dart';
import 'package:flutter_team2_project/widgets/cart/promo_code_box.dart';
import 'package:flutter_team2_project/screens/checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final promo = TextEditingController();
  double discount = 0;

  final items = [
    CartItemModel(
      id: '1',
      title: 'Velvet Caramel Macchiato',
      subtitle: 'Medium • Oat Milk',
      price: 7.00,
      imageUrl: "assets/images/products/velvet.jpg",
      quantity: 1,
    ),
    CartItemModel(
      id: '2',
      title: 'Oat Cortado',
      subtitle: 'Small • Barista Oat',
      price: 5.50,
      imageUrl: "assets/images/products/oat.jpg",
      quantity: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double sub = 0;
    for (var i in items) {
      sub += i.price * i.quantity;
    }
    sub -= sub * discount;
    final tax = sub * 0.08;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              const Text(
                'Your Order',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Downtown Flagship • Pick-up',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              for (var i in items)
                CartItemCard(
                  item: i,
                  onIncrement: () => setState(() => i.quantity++),
                  onDecrement: () => setState(() {
                    i.quantity > 1 ? i.quantity-- : items.remove(i);
                  }),
                ),
              PromoCodeBox(controller: promo),
              OrderSummaryCard(subtotal: sub, tax: tax, total: sub + tax),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: GoldButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                  ),
                  title: 'Checkout',
                ),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
