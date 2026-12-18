import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/cart_item_model.dart';
import 'package:flutter_team2_project/widgets/profile/account_settings_section.dart';
import 'package:flutter_team2_project/widgets/profile/header_profile.dart';
import 'package:flutter_team2_project/widgets/profile/user_profile_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderProfile(),
              const SizedBox(height: 20),
              const UserProfileCard(),
              const SizedBox(height: 20),
              const AccountSettingsSection(),
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Logged out')));
                },
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cardDark,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.logout, size: 20, color: Color(0xffFF897D)),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Log Out',
                          style: TextStyle(
                            color: Color(0xffFF897D),

                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: Color(0xffFF897D),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
