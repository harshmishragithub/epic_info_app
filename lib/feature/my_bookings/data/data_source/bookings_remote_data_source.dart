import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../model/booking_model.dart';

class BookingsRemoteDataSource {
  final Dio dio;

  const BookingsRemoteDataSource({required this.dio});

  static const _endpoint =
      'https://6b08282658419b87a43940a4.mockapi.io/bookings';

  Future<List<BookingModel>> getBookings() async {
    try {
      final response = await dio.get(_endpoint);
      if (response.statusCode == 200 && response.data is List) {
        final list = response.data as List<dynamic>;
        return list
            .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw ServerException(
        'Failed to load bookings (status: ${response.statusCode})',
      );
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error while loading bookings');
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  Future<BookingModel> createBooking(BookingModel model) async {
    try {
      final response = await dio.post(_endpoint, data: model.toJson());
      if ((response.statusCode == 200 || response.statusCode == 201) &&
          response.data is Map<String, dynamic>) {
        return BookingModel.fromJson(response.data as Map<String, dynamic>);
      }
      throw ServerException(
        'Failed to create booking (status: ${response.statusCode})',
      );
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error while creating booking');
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  Future<BookingModel> updateBooking(BookingModel model) async {
    final id = model.id;
    if (id == null || id.isEmpty) {
      throw const ServerException('Booking ID is required for update');
    }
    try {
      final response = await dio.put('$_endpoint/$id', data: model.toJson());
      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        return BookingModel.fromJson(response.data as Map<String, dynamic>);
      }
      throw ServerException(
        'Failed to update booking (status: ${response.statusCode})',
      );
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error while updating booking');
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
