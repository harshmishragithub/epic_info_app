import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class BookingTimeSlotSelector extends StatelessWidget {
  final List<String> timeSlots;
  final String? selectedTime;
  final ValueChanged<String> onSelected;

  const BookingTimeSlotSelector({
    super.key,
    required this.timeSlots,
    required this.selectedTime,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: timeSlots.map((slot) {
        final active = selectedTime == slot;
        return GestureDetector(
          onTap: () => onSelected(slot),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: active ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: active ? AppColors.primary : AppColors.divider,
              ),
            ),
            child: Text(
              slot,
              style: TextStyle(
                color: active ? AppColors.onPrimary : AppColors.textMid,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
