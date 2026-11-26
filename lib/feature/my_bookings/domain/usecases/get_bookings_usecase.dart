import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/booking_entity.dart';
import '../repo_interface/bookings_repo_interface.dart';

class GetBookingsUsecase {
  final BookingsRepoInterface repository;

  const GetBookingsUsecase({required this.repository});

  Future<Either<Failure, List<BookingEntity>>> call() {
    return repository.getBookings();
  }
}
