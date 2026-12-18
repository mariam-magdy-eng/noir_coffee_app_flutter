import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';

class PickupTimeSelector extends StatefulWidget {
  const PickupTimeSelector({super.key});

  @override
  State<PickupTimeSelector> createState() => _PickupTimeSelectorState();
}

class _PickupTimeSelectorState extends State<PickupTimeSelector> {
  final times = ['In 10 mins', 'In 20 mins', 'In 30 mins'];
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        const Text(
          'Pick-up Time',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          spacing: 10,
          children: [
            for (int i = 0; i < times.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selected = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.cardDark,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected == i
                            ? AppColors.goldAccent
                            : AppColors.borderSubtle,
                      ),
                    ),
                    child: Text(
                      times[i],
                      style: TextStyle(
                        color: selected == i
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
