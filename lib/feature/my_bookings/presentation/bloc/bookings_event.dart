import 'package:equatable/equatable.dart';
import '../../domain/entities/booking_entity.dart';

abstract class BookingsEvent extends Equatable {
  const BookingsEvent();

  @override
  List<Object?> get props => [];
}

class GetBookingsEvent extends BookingsEvent {
  const GetBookingsEvent();
}

class CreateBookingEvent extends BookingsEvent {
  final BookingEntity booking;

  const CreateBookingEvent(this.booking);

  @override
  List<Object?> get props => [booking];
}

class UpdateBookingEvent extends BookingsEvent {
  final BookingEntity booking;

  const UpdateBookingEvent(this.booking);

  @override
  List<Object?> get props => [booking];
}
