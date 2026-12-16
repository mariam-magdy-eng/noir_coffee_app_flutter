import 'dart:ui';

class CartItemModel {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final String imageUrl; // أو asset path
  int quantity;

  CartItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}

class AppColors {
  static const background = Color(0xFF141518);
  static const cardDark = Color(0xFF1C1917);
  static const borderSubtle = Color(0xFF2E2925);
  static const goldAccent = Color(0xFFD4AF37);
  static const peachButton = Color(0xFFE6C8A8);
  static const textPrimary = Color(0xFfFFFFFF);
  static const textSecondary = Color(0xFFA39E93);
}
