import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ProfileStatItem {
  final String value;
  final String label;

  const ProfileStatItem({
    required this.value,
    required this.label,
  });
}

class ProfileStatsCard extends StatelessWidget {
  final List<ProfileStatItem> stats;

  const ProfileStatsCard({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          for (var i = 0; i < stats.length; i++) ...[
            if (i > 0)
              Container(width: 1, height: 34, color: AppColors.divider),
            _StatTile(item: stats[i]),
          ],
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final ProfileStatItem item;

  const _StatTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            item.value,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            style: const TextStyle(color: AppColors.textMid, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
