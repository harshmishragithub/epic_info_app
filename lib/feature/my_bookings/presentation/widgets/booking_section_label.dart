import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class BookingSectionLabel extends StatelessWidget {
  final String label;

  const BookingSectionLabel({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
    );
  }
}
