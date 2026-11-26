import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/booking_entity.dart';
import '../bloc/bookings_bloc.dart';
import '../bloc/bookings_event.dart';
import '../bloc/bookings_state.dart';
import '../widgets/booking_widgets.dart';

class BookingFormScreen extends StatefulWidget {
  final Map<String, dynamic> service;
  const BookingFormScreen({super.key, required this.service});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  DateTime? _selectedDate;
  String? _selectedTime;
  final _addressCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _confirmed = false;

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  static const _timeSlots = [
    '08:00 AM', '09:00 AM', '10:00 AM', '11:00 AM',
    '12:00 PM', '02:00 PM', '03:00 PM', '04:00 PM', '05:00 PM',
  ];

  String _formatDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]} ${date.year}';

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            onPrimary: AppColors.onPrimary,
            surface: AppColors.surface,
            onSurface: AppColors.textDark,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _confirm() {
    if (_selectedDate == null ||
        _selectedTime == null ||
        _addressCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
          backgroundColor: AppColors.accent,
        ),
      );
      return;
    }

    final booking = BookingEntity(
      title: widget.service['title'] as String? ?? 'Service',
      category: widget.service['category'] as String? ?? '',
      date: _formatDate(_selectedDate!),
      time: _selectedTime!,
      price: widget.service['price'] as String? ?? '',
      address: _addressCtrl.text.trim(),
      notes: _notesCtrl.text.trim(),
      status: 'Upcoming',
    );

    context.read<BookingsBloc>().add(CreateBookingEvent(booking));
  }

  @override
  void dispose() {
    _addressCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_confirmed) return BookingSuccessView(service: widget.service);

    return BlocConsumer<BookingsBloc, BookingsState>(
      listener: (context, state) {
        if (state is BookingsLoaded) {
          if (state.lastCreated != null) {
            setState(() => _confirmed = true);
          } else if (state.actionError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.actionError!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        }
      },
      builder: (context, state) {
        final isSubmitting = state is BookingsLoaded && state.isSubmitting;

        return Scaffold(
          backgroundColor: AppColors.bg,
          appBar: AppBar(
            title: const Text('Book Service'),
            leading: BackButton(onPressed: () => context.pop()),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BookingServiceSummaryCard(service: widget.service),
                const SizedBox(height: 28),
                const BookingSectionLabel(label: 'Select Date *'),
                const SizedBox(height: 10),
                BookingDatePickerField(
                  selectedDate: _selectedDate,
                  onTap: _pickDate,
                ),
                const SizedBox(height: 24),
                const BookingSectionLabel(label: 'Select Time *'),
                const SizedBox(height: 10),
                BookingTimeSlotSelector(
                  timeSlots: _timeSlots,
                  selectedTime: _selectedTime,
                  onSelected: (t) => setState(() => _selectedTime = t),
                ),
                const SizedBox(height: 24),
                const BookingSectionLabel(label: 'Service Address *'),
                const SizedBox(height: 10),
                TextField(
                  controller: _addressCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Enter your full address...',
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 44),
                      child: Icon(
                        Icons.location_on_outlined,
                        color: AppColors.textLight,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const BookingSectionLabel(label: 'Additional Notes (optional)'),
                const SizedBox(height: 10),
                TextField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    hintText: 'Any special instructions...',
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: BookingConfirmBottomBar(
            onConfirm: isSubmitting ? () {} : _confirm,
          ),
        );
      },
    );
  }
}
