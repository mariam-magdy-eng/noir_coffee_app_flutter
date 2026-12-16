import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF2E2925)),
      ),
      child: const Column(
        children: [
          StatusRow(
            icon: Icons.check_circle,
            iconColor: Color(0xFFD4AF37),
            title: 'Order Received',
            titleColor: Color(0xFFFFFFFF),
            time: '10:02 AM',
            timeColor: Color(0xFFD4AF37),
          ),
          Divider(height: 17, thickness: 1, color: Color(0xFF2E2925)),
          StatusRow(
            icon: Icons.coffee,
            iconColor: Color(0xFFD4AF37),
            title: 'Preparing',
            titleColor: Color(0xFFFFFFFF),
            time: 'In Progress',
            timeColor: Color(0xFFD4AF37),
          ),
          Divider(height: 17, thickness: 1, color: Color(0xFF2E2925)),
          StatusRow(
            icon: Icons.circle_outlined,
            iconColor: Color(0xFFA39E93),
            title: 'Ready for Pick-up',
            titleColor: Color(0xFFA39E93),
            time: '~10:12 AM',
            timeColor: Color(0xFFA39E93),
          ),
        ],
      ),
    );
  }
}

class StatusRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Color titleColor;
  final String time;
  final Color timeColor;

  const StatusRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.titleColor,
    required this.time,
    required this.timeColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Text(time, style: TextStyle(color: timeColor, fontSize: 13)),
        ],
      ),
    );
  }
}