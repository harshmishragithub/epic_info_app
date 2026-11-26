import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class PaymentMethodsSheet extends StatefulWidget {
  final List<Map<String, dynamic>> methods;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const PaymentMethodsSheet({
    super.key,
    required this.methods,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  State<PaymentMethodsSheet> createState() => _PaymentMethodsSheetState();
}

class _PaymentMethodsSheetState extends State<PaymentMethodsSheet> {
  late int _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Methods',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Choose your default payment method',
            style: TextStyle(color: AppColors.textMid, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ...List.generate(widget.methods.length, (i) {
            final method = widget.methods[i];
            final isSelected = i == _selected;
            return GestureDetector(
              onTap: () {
                setState(() => _selected = i);
                widget.onSelected(i);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryLight
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.divider,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      method['icon'] as IconData,
                      color: isSelected ? AppColors.primary : AppColors.textMid,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            method['title'] as String,
                            style: const TextStyle(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            method['subtitle'] as String,
                            style: const TextStyle(
                              color: AppColors.textMid,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isSelected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      color:
                          isSelected ? AppColors.primary : AppColors.textLight,
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
