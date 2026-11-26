import 'package:dartz/dartz.dart';
import 'package:epic_info_work/core/error/exceptions.dart';
import 'package:epic_info_work/core/error/failures.dart';
import 'package:epic_info_work/feature/all_services/data/data_source/all_services_remote_data_source.dart';
import 'package:epic_info_work/feature/all_services/domain/entities/all_services_entity.dart';
import 'package:epic_info_work/feature/all_services/domain/repo_interface/all_services_repo_interface.dart';

class AllServicesRepoImpl implements AllServicesRepoInterface {
  final AllServicesRemoteDataSource remoteDataSource;

  const AllServicesRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AllServicesEntity>>> getServices() async {
    try {
      final models = await remoteDataSource.getServices();
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
