import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class HomeCategoriesList extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final ValueChanged<String> onCategoryTap;

  const HomeCategoriesList({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 108,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) {
          final cat = categories[i];
          final label = cat['label'] as String;
          return GestureDetector(
            onTap: () => onCategoryTap(label),
            child: SizedBox(
              width: 66,
              child: Column(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Icon(
                      cat['icon'] as IconData,
                      color: AppColors.primary,
                      size: 25,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textMid,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
