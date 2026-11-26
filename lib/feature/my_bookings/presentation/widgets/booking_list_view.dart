import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../nav/nav_cubit.dart';
import '../../domain/entities/booking_entity.dart';
import 'booking_card.dart';

class BookingListView extends StatelessWidget {
  final List<BookingEntity> bookings;
  final String emptyMessage;
  final Future<void> Function()? onRefresh;
  final ValueChanged<BookingEntity>? onCancel;
  final ValueChanged<BookingEntity>? onReschedule;

  const BookingListView({
    super.key,
    required this.bookings,
    required this.emptyMessage,
    this.onRefresh,
    this.onCancel,
    this.onReschedule,
  });

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 56,
              color: AppColors.textLight,
            ),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
              style: const TextStyle(color: AppColors.textMid, fontSize: 15),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => context.read<NavCubit>().setTab(1),
              child: const Text(
                'Browse Services',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final list = ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: bookings.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final booking = bookings[i];
        return BookingCard(
          booking: booking,
          onCancel: onCancel != null ? () => onCancel!(booking) : null,
          onReschedule:
              onReschedule != null ? () => onReschedule!(booking) : null,
        );
      },
    );

    if (onRefresh == null) return list;
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: onRefresh!,
      child: list,
    );
  }
}
