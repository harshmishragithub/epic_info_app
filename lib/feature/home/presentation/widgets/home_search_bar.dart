import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class HomeSearchBar extends StatelessWidget {
  final VoidCallback onTap;

  const HomeSearchBar({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Row(
          children: [
            Icon(Icons.search, color: AppColors.textLight, size: 20),
            SizedBox(width: 10),
            Text(
              'Search services...',
              style: TextStyle(color: AppColors.textLight, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
