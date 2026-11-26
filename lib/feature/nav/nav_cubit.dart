import 'package:flutter_bloc/flutter_bloc.dart';

class NavCubit extends Cubit<int> {
  NavCubit() : super(0);

  String? _pendingCategory;

  void setTab(int index) => emit(index);

  void openServicesCategory(String category) {
    _pendingCategory = category;
    emit(1);
  }

  String? consumePendingCategory() {
    final cat = _pendingCategory;
    _pendingCategory = null;
    return cat;
  }
}
