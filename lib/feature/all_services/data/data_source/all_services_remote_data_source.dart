import 'package:dio/dio.dart';
import 'package:epic_info_work/core/error/exceptions.dart';
import 'package:epic_info_work/feature/all_services/data/model/all_services_model.dart';

class AllServicesRemoteDataSource {
  final Dio dio;

  const AllServicesRemoteDataSource({required this.dio});

  static const _endpoint =
      'https://6b08282658419b87a43940a4.mockapi.io/allservices';

  Future<List<AllServicesModel>> getServices() async {
    try {
      final response = await dio.get(_endpoint);
      if (response.statusCode == 200 && response.data is List) {
        final list = response.data as List<dynamic>;
        return list
            .map((e) => AllServicesModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw ServerException(
        'Failed to load services (status: ${response.statusCode})',
      );
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error while loading services');
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
