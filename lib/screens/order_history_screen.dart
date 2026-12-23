import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';
import 'package:flutter_team2_project/widgets/order_history/order_history_card.dart';
import 'package:flutter_team2_project/widgets/order_history/order_history_header.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderHistoryHeader(onBack: () => Navigator.pop(context)),
              const SizedBox(height: 20),
              OrderHistoryCard(
                dateAndTime: 'Today • 10:02 AM',
                orderCode: '#NR-849',
                status: 'Preparing',
                itemsSummary: '1× Velvet Caramel Macchiato, 1× Oat Cortado',
                totalPrice: '\$13.50',
                isPreparing: true,
              ),
              OrderHistoryCard(
                dateAndTime: 'Dec 10, 2026 • 09:15 AM',
                orderCode: '#NR-812',
                status: 'Completed',
                itemsSummary:
                    '1× Obsidian Reserve Beans (250g), 1× Noir Espresso',
                totalPrice: '\$26.75',
                isPreparing: false,
              ),
              OrderHistoryCard(
                dateAndTime: 'Dec 04, 2026 • 04:40 PM',
                orderCode: '#NR-784',
                status: 'Completed',
                itemsSummary: '2× Smoked Maple Oat Latte',
                totalPrice: '\$12.50',
                isPreparing: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
