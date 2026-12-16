// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';
import 'package:flutter_team2_project/profile&setting/profile_setting_tile.dart';
import 'package:flutter_team2_project/screens/order_history_screen.dart';

class AccountSettingsSection extends StatefulWidget {
  const AccountSettingsSection({super.key});

  @override
  State<AccountSettingsSection> createState() => _AccountSettingsSectionState();
}

class _AccountSettingsSectionState extends State<AccountSettingsSection> {
  bool _notificationsEnabled = true;

  Widget divider() {
    return const Divider(
      height: 1,
      thickness: 1,
      color: Color(0xFF2E2925),
      indent: 16,
      endIndent: 16,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF2E2925)),
      ),
      child: Column(
        children: [
          ProfileSettingTile(
            icon: Icons.location_on_outlined,
            title: 'Saved Addresses',
            onTap: () {},
          ),
          divider(),
          ProfileSettingTile(
            icon: Icons.credit_card_outlined,
            title: 'Payment Methods',
            onTap: () {},
          ),
          divider(),
          ProfileSettingTile(
            icon: Icons.receipt_long_outlined,
            title: 'Order History',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderHistoryScreen()),
              );
            },
          ),
          divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_none,
                  size: 20,
                  color: Color(0xffD4AF37),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Notifications',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Switch(
                  value: _notificationsEnabled,
                  activeColor: Colors.black,
                  activeTrackColor: AppColors.goldAccent,
                  onChanged: (val) =>
                      setState(() => _notificationsEnabled = val),
                ),
              ],
            ),
          ),
          divider(),
          ProfileSettingTile(
            icon: Icons.language,
            title: 'Language',
            trailingText: 'English',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
