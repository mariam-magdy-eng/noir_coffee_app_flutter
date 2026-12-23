import 'package:flutter/material.dart';
import 'package:flutter_team2_project/screens/order_confirmation_screen.dart';
import 'package:flutter_team2_project/widgets/checkout/checkoutheader.dart';
import 'package:flutter_team2_project/widgets/checkout/gold_button.dart';
import 'package:flutter_team2_project/widgets/checkout/pickup_time_selector.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _payments = [
    ('Credit Card', 'Visa ending in 4242', Icons.credit_card),
    ('Apple Pay', 'Express one-tap checkout', Icons.phone_iphone),
    ('Cash on Pick-up', 'Pay at the reserve counter', Icons.payments_outlined),
  ];

  int _selectedPayment = 0;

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
              CheckoutHeader(onBack: () => Navigator.pop(context)),
              const SizedBox(height: 24),
              const PickupTimeSelector(),
              const SizedBox(height: 24),
              const Text(
                'Payment Method',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              for (int i = 0; i < _payments.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _selectedPayment = i),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardDark,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: _selectedPayment == i
                            ? AppColors.goldAccent
                            : AppColors.borderSubtle,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.borderSubtle),
                          ),
                          child: Icon(
                            _payments[i].$3,
                            size: 20,
                            color: _selectedPayment == i
                                ? AppColors.goldAccent
                                : AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _payments[i].$1,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _payments[i].$2,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: _selectedPayment == i
                              ? AppColors.goldAccent
                              : Colors.transparent,
                          child: CircleAvatar(
                            radius: _selectedPayment == i ? 5 : 8.5,
                            backgroundColor: AppColors.cardDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: GoldButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderConfirmationScreen(),
                      ),
                    );
                  },
                  title: 'Place Order',
                ),
              ),
              SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }
}
