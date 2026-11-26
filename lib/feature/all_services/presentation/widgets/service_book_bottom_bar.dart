import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ServiceBookBottomBar extends StatelessWidget {
  final String price;
  final VoidCallback onBookPressed;

  const ServiceBookBottomBar({
    super.key,
    required this.price,
    required this.onBookPressed,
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
        child: Row(
          children: [
            if (price.isNotEmpty) ...[
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(color: AppColors.textMid, fontSize: 11),
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
            ],
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: onBookPressed,
                  child: const Text('Book Now'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
