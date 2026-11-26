import 'package:equatable/equatable.dart';
import '../../domain/entities/booking_entity.dart';

abstract class BookingsState extends Equatable {
  const BookingsState();

  @override
  List<Object?> get props => [];
}

class BookingsInitial extends BookingsState {
  const BookingsInitial();
}

class BookingsLoading extends BookingsState {
  const BookingsLoading();
}

class BookingsLoaded extends BookingsState {
  final List<BookingEntity> bookings;
  final bool isSubmitting;
  final BookingEntity? lastCreated;
  final String? actionMessage;
  final String? actionError;

  const BookingsLoaded(
    this.bookings, {
    this.isSubmitting = false,
    this.lastCreated,
    this.actionMessage,
    this.actionError,
  });

  BookingsLoaded copyWith({
    List<BookingEntity>? bookings,
    bool? isSubmitting,
    BookingEntity? lastCreated,
    String? actionMessage,
    String? actionError,
  }) {
    return BookingsLoaded(
      bookings ?? this.bookings,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      lastCreated: lastCreated,
      actionMessage: actionMessage,
      actionError: actionError,
    );
  }

  @override
  List<Object?> get props => [
        bookings,
        isSubmitting,
        lastCreated,
        actionMessage,
        actionError,
      ];
}

class BookingsError extends BookingsState {
  final String message;

  const BookingsError(this.message);

  @override
  List<Object?> get props => [message];
}
