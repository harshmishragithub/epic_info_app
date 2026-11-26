import 'package:epic_info_work/feature/all_services/domain/usecases/get_all_services_usecase.dart';
import 'package:epic_info_work/feature/all_services/presentation/bloc/services_event.dart';
import 'package:epic_info_work/feature/all_services/presentation/bloc/services_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {
  final GetAllServicesUsecase servicesUsecase;

  ServicesBloc({required this.servicesUsecase}) : super(ServicesInitial()) {
    on<GetAllServicesEvent>(_onGetAllServices);
  }

  Future<void> _onGetAllServices(
    GetAllServicesEvent event,
    Emitter<ServicesState> emit,
  ) async {
    emit(ServicesLoading());
    final result = await servicesUsecase();
    result.fold(
      (failure) => emit(ServicesError(failure.message)),
      (services) => emit(ServicesLoaded(services)),
    );
  }
}
