import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/booking_entity.dart';
import '../repo_interface/bookings_repo_interface.dart';

class CreateBookingUsecase {
  final BookingsRepoInterface repository;

  const CreateBookingUsecase({required this.repository});

  Future<Either<Failure, BookingEntity>> call(BookingEntity booking) {
    return repository.createBooking(booking);
  }
}
