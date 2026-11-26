import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ProfileMenuCard extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final ValueChanged<String>? onItemTap;

  const ProfileMenuCard({
    super.key,
    required this.items,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            ListTile(
              onTap: () => onItemTap?.call(items[i]['label'] as String),
              leading: Icon(
                items[i]['icon'] as IconData,
                color: AppColors.primary,
                size: 21,
              ),
              title: Text(
                items[i]['label'] as String,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textLight,
                size: 20,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            ),
            if (i < items.length - 1)
              const Divider(
                color: AppColors.divider,
                height: 1,
                indent: 52,
              ),
          ],
        ],
      ),
    );
  }
}
