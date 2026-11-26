import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../nav/nav_cubit.dart';
import '../../domain/entities/all_services_entity.dart';
import '../bloc/services_bloc.dart';
import '../bloc/services_event.dart';
import '../bloc/services_state.dart';
import '../widgets/service_widgets.dart';

const _filterTabs = [
  'All', 'Cleaning', 'Plumbing', 'Electrical',
  'Painting', 'AC Repair', 'Laundry', 'Pest Control', 'Carpentry',
];

class ServiceListScreen extends StatefulWidget {
  final String initialCategory;
  const ServiceListScreen({super.key, this.initialCategory = 'All'});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  late String _selected;
  String _query = '';
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selected = widget.initialCategory;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<AllServicesEntity> _filter(List<AllServicesEntity> services) {
    return services.where((s) {
      final matchCat = _selected == 'All' || s.category == _selected;
      final matchQ = _query.isEmpty ||
          (s.title ?? '').toLowerCase().contains(_query.toLowerCase());
      return matchCat && matchQ;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NavCubit, int>(
      listener: (context, tabIndex) {
        if (tabIndex == 1) {
          final pending = context.read<NavCubit>().consumePendingCategory();
          if (pending != null && _filterTabs.contains(pending)) {
            setState(() => _selected = pending);
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: const Text('Services'),
          automaticallyImplyLeading: false,
        ),
        body: Column(
          children: [
            // Search
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: ServiceSearchBar(
                controller: _ctrl,
                query: _query,
                onChanged: (v) => setState(() => _query = v),
                onClear: () {
                  _ctrl.clear();
                  setState(() => _query = '');
                },
              ),
            ),
            // Filter chips
            ServiceFilterChips(
              tabs: _filterTabs,
              selectedTab: _selected,
              onSelected: (tab) => setState(() => _selected = tab),
            ),
            const SizedBox(height: 8),
            // List
            Expanded(
              child: BlocBuilder<ServicesBloc, ServicesState>(
                builder: (context, state) {
                  if (state is ServicesLoading || state is ServicesInitial) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ServicesError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColors.textMid),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<ServicesBloc>()
                                  .add(GetAllServicesEvent()),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  if (state is ServicesLoaded) {
                    final filtered = _filter(state.services);
                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text(
                          'No services found',
                          style: TextStyle(color: AppColors.textMid),
                        ),
                      );
                    }
                    return RefreshIndicator(
                      color: AppColors.primary,
                      onRefresh: () async {
                        context
                            .read<ServicesBloc>()
                            .add(GetAllServicesEvent());
                      },
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) =>
                            ServiceListCard(service: filtered[i]),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
