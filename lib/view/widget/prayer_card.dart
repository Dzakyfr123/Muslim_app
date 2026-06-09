import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';

class PrayerCard extends StatelessWidget {
  final String name;
  final String time;
  final String emoji;
  final bool isNext;

  const PrayerCard({
    super.key,
    required this.name,
    required this.time,
    required this.emoji,
    this.isNext = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: isNext
            ? AppColor.primaryGradient
            : AppColor.surfaceGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isNext
              ? AppColor.gold.withOpacity(0.5)
              : AppColor.primaryLight.withOpacity(0.2),
          width: isNext ? 1.5 : 1,
        ),
        boxShadow: isNext
            ? [
                BoxShadow(
                  color: AppColor.primary.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: isNext ? AppColor.gold : AppColor.textPrimary,
                    fontSize: 15,
                    fontWeight: isNext ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
                if (isNext)
                  const Text(
                    'Waktu sholat berikutnya',
                    style: TextStyle(
                      color: AppColor.textSecondary,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: isNext
                  ? AppColor.gold.withOpacity(0.2)
                  : AppColor.primary.withOpacity(0.3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              time,
              style: TextStyle(
                color: isNext ? AppColor.gold : AppColor.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
