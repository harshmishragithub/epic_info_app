import 'package:dartz/dartz.dart';
import 'package:epic_info_work/core/error/failures.dart';
import 'package:epic_info_work/feature/all_services/domain/entities/all_services_entity.dart';
import 'package:epic_info_work/feature/all_services/domain/repo_interface/all_services_repo_interface.dart';

class GetAllServicesUsecase {
  final AllServicesRepoInterface repository;

  const GetAllServicesUsecase({required this.repository});

  Future<Either<Failure, List<AllServicesEntity>>> call() {
    return repository.getServices();
  }
}
