import 'package:dio/dio.dart';
import 'package:epic_info_work/feature/all_services/data/data_source/all_services_remote_data_source.dart';
import 'package:epic_info_work/feature/all_services/data/repo_impl/all_services_repo_impl.dart';
import 'package:epic_info_work/feature/all_services/domain/repo_interface/all_services_repo_interface.dart';
import 'package:epic_info_work/feature/all_services/domain/usecases/get_all_services_usecase.dart';
import 'package:epic_info_work/feature/all_services/presentation/bloc/services_bloc.dart';
import 'package:epic_info_work/feature/auth/bloc/auth_bloc.dart';
import 'package:epic_info_work/feature/my_bookings/my_bookings.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core / External
  sl.registerLazySingleton<Dio>(() => Dio());

  // Auth
  sl.registerFactory<AuthBloc>(() => AuthBloc());

  // All Services — Data Source, Repo, Use Case, BLoC
  sl.registerLazySingleton<AllServicesRemoteDataSource>(
    () => AllServicesRemoteDataSource(dio: sl()),
  );
  sl.registerLazySingleton<AllServicesRepoInterface>(
    () => AllServicesRepoImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<GetAllServicesUsecase>(
    () => GetAllServicesUsecase(repository: sl()),
  );
  sl.registerFactory<ServicesBloc>(
    () => ServicesBloc(servicesUsecase: sl()),
  );

  // My Bookings — Data Source, Repo, Use Cases, BLoC
  sl.registerLazySingleton<BookingsRemoteDataSource>(
    () => BookingsRemoteDataSource(dio: sl()),
  );
  sl.registerLazySingleton<BookingsRepoInterface>(
    () => BookingsRepoImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<GetBookingsUsecase>(
    () => GetBookingsUsecase(repository: sl()),
  );
  sl.registerLazySingleton<CreateBookingUsecase>(
    () => CreateBookingUsecase(repository: sl()),
  );
  sl.registerLazySingleton<UpdateBookingUsecase>(
    () => UpdateBookingUsecase(repository: sl()),
  );
  sl.registerFactory<BookingsBloc>(
    () => BookingsBloc(
      getBookingsUsecase: sl(),
      createBookingUsecase: sl(),
      updateBookingUsecase: sl(),
    ),
  );
}
