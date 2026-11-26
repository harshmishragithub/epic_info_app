import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class BookingConfirmBottomBar extends StatelessWidget {
  final VoidCallback onConfirm;

  const BookingConfirmBottomBar({
    super.key,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: onConfirm,
            child: const Text('Confirm Booking'),
          ),
        ),
      ),
    );
  }
}
