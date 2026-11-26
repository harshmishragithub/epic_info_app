import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class NotificationsSheet extends StatefulWidget {
  final bool bookingUpdates;
  final bool serviceReminders;
  final bool promotionalOffers;
  final void Function(bool booking, bool reminders, bool promos) onChanged;

  const NotificationsSheet({
    super.key,
    required this.bookingUpdates,
    required this.serviceReminders,
    required this.promotionalOffers,
    required this.onChanged,
  });

  @override
  State<NotificationsSheet> createState() => _NotificationsSheetState();
}

class _NotificationsSheetState extends State<NotificationsSheet> {
  late bool _bookingUpdates;
  late bool _serviceReminders;
  late bool _promotionalOffers;

  @override
  void initState() {
    super.initState();
    _bookingUpdates = widget.bookingUpdates;
    _serviceReminders = widget.serviceReminders;
    _promotionalOffers = widget.promotionalOffers;
  }

  void _notify() =>
      widget.onChanged(_bookingUpdates, _serviceReminders, _promotionalOffers);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Notifications',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.primary,
            title: const Text(
              'Booking Updates',
              style: TextStyle(color: AppColors.textDark, fontSize: 14),
            ),
            subtitle: const Text(
              'Status changes and technician arrival alerts',
              style: TextStyle(color: AppColors.textMid, fontSize: 12),
            ),
            value: _bookingUpdates,
            onChanged: (v) {
              setState(() => _bookingUpdates = v);
              _notify();
            },
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.primary,
            title: const Text(
              'Service Reminders',
              style: TextStyle(color: AppColors.textDark, fontSize: 14),
            ),
            subtitle: const Text(
              'Upcoming appointment reminders',
              style: TextStyle(color: AppColors.textMid, fontSize: 12),
            ),
            value: _serviceReminders,
            onChanged: (v) {
              setState(() => _serviceReminders = v);
              _notify();
            },
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.primary,
            title: const Text(
              'Offers & Discounts',
              style: TextStyle(color: AppColors.textDark, fontSize: 14),
            ),
            subtitle: const Text(
              'Seasonal deals and first-booking offers',
              style: TextStyle(color: AppColors.textMid, fontSize: 12),
            ),
            value: _promotionalOffers,
            onChanged: (v) {
              setState(() => _promotionalOffers = v);
              _notify();
            },
          ),
        ],
      ),
    );
  }
}
