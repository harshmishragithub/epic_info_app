import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repo_interface/bookings_repo_interface.dart';
import '../data_source/bookings_remote_data_source.dart';
import '../mapper/booking_mapper.dart';

class BookingsRepoImpl implements BookingsRepoInterface {
  final BookingsRemoteDataSource remoteDataSource;

  const BookingsRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<BookingEntity>>> getBookings() async {
    try {
      final models = await remoteDataSource.getBookings();
      return Right(BookingMapper.toEntityList(models));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> createBooking(
    BookingEntity booking,
  ) async {
    try {
      final created = await remoteDataSource.createBooking(
        BookingMapper.toModel(booking),
      );
      return Right(BookingMapper.toEntity(created));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> updateBooking(
    BookingEntity booking,
  ) async {
    try {
      final updated = await remoteDataSource.updateBooking(
        BookingMapper.toModel(booking),
      );
      return Right(BookingMapper.toEntity(updated));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
