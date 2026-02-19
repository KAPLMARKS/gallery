import 'package:flutter/material.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/core/theme/app_fonts.dart';

class StatusPlaceholder extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onRetry;

  const StatusPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: const BoxDecoration(
                color: AppColors.greyLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: AppColors.grey),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: AppFonts.body.copyWith(
                color: AppColors.grey,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppFonts.body.copyWith(
                color: AppColors.grey,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              TextButton(
                onPressed: onRetry,
                child: Text(
                  'Try again',
                  style: AppFonts.body.copyWith(color: AppColors.main),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
