import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';

class OrderHistoryCard extends StatelessWidget {
  final String dateAndTime;
  final String orderCode;
  final String status;
  final String itemsSummary;
  final String totalPrice;
  final bool isPreparing;

  const OrderHistoryCard({
    super.key,
    required this.dateAndTime,
    required this.orderCode,
    required this.status,
    required this.itemsSummary,
    required this.totalPrice,
    required this.isPreparing,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isPreparing ? AppColors.goldAccent : AppColors.textPrimary;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPreparing ? AppColors.goldAccent : const Color(0xFF2E2925),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '$dateAndTime  $orderCode',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isPreparing
                      ? AppColors.goldAccent.withOpacity(0.15)
                      : const Color(0xFF2A2623),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: isPreparing
                        ? AppColors.goldAccent
                        : AppColors.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            itemsSummary,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Paid',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    totalPrice,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(
                  isPreparing ? Icons.schedule : Icons.refresh,
                  size: 14,
                  color: accent,
                ),
                label: Text(
                  isPreparing ? 'Track Order' : 'Re-order',
                  style: TextStyle(
                    color: accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isPreparing
                        ? AppColors.goldAccent
                        : const Color(0xFF3A3530),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
