import 'package:dartz/dartz.dart';
import 'package:epic_info_work/core/error/failures.dart';
import 'package:epic_info_work/feature/all_services/domain/entities/all_services_entity.dart';

abstract class AllServicesRepoInterface {
  Future<Either<Failure, List<AllServicesEntity>>> getServices();
}
