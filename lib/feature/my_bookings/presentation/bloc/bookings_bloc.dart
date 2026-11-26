import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_bookings_usecase.dart';
import '../../domain/usecases/update_booking_usecase.dart';
import 'bookings_event.dart';
import 'bookings_state.dart';

class BookingsBloc extends Bloc<BookingsEvent, BookingsState> {
  final GetBookingsUsecase getBookingsUsecase;
  final CreateBookingUsecase createBookingUsecase;
  final UpdateBookingUsecase updateBookingUsecase;

  BookingsBloc({
    required this.getBookingsUsecase,
    required this.createBookingUsecase,
    required this.updateBookingUsecase,
  }) : super(const BookingsInitial()) {
    on<GetBookingsEvent>(_onGetBookings);
    on<CreateBookingEvent>(_onCreateBooking);
    on<UpdateBookingEvent>(_onUpdateBooking);
  }

  List<BookingEntity> get _currentBookings {
    final s = state;
    return s is BookingsLoaded ? s.bookings : const [];
  }

  Future<void> _onGetBookings(
    GetBookingsEvent event,
    Emitter<BookingsState> emit,
  ) async {
    emit(const BookingsLoading());
    final result = await getBookingsUsecase();
    result.fold(
      (failure) => emit(BookingsError(failure.message)),
      (bookings) => emit(BookingsLoaded(bookings)),
    );
  }

  Future<void> _onCreateBooking(
    CreateBookingEvent event,
    Emitter<BookingsState> emit,
  ) async {
    final current = _currentBookings;
    emit(BookingsLoaded(current, isSubmitting: true));

    final result = await createBookingUsecase(event.booking);
    result.fold(
      (failure) => emit(
        BookingsLoaded(current, actionError: failure.message),
      ),
      (created) => emit(
        BookingsLoaded(
          [created, ...current],
          lastCreated: created,
          actionMessage: 'Booking confirmed',
        ),
      ),
    );
  }

  Future<void> _onUpdateBooking(
    UpdateBookingEvent event,
    Emitter<BookingsState> emit,
  ) async {
    final current = _currentBookings;
    emit(BookingsLoaded(current, isSubmitting: true));

    final result = await updateBookingUsecase(event.booking);
    result.fold(
      (failure) => emit(
        BookingsLoaded(current, actionError: failure.message),
      ),
      (updated) {
        final next = current
            .map((b) => b.id == updated.id ? updated : b)
            .toList();
        emit(
          BookingsLoaded(
            next,
            actionMessage: updated.status == 'Cancelled'
                ? 'Booking cancelled'
                : 'Booking rescheduled',
          ),
        );
      },
    );
  }
}
