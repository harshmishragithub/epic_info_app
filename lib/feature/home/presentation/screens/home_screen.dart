import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../all_services/presentation/bloc/services_bloc.dart';
import '../../../all_services/presentation/bloc/services_state.dart';
import '../../../nav/nav_cubit.dart';
import '../widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _categories = [
    {'icon': Icons.cleaning_services_outlined,     'label': 'Cleaning'},
    {'icon': Icons.plumbing_outlined,              'label': 'Plumbing'},
    {'icon': Icons.electrical_services_outlined,   'label': 'Electrical'},
    {'icon': Icons.format_paint_outlined,          'label': 'Painting'},
    {'icon': Icons.ac_unit_outlined,               'label': 'AC Repair'},
    {'icon': Icons.local_laundry_service_outlined, 'label': 'Laundry'},
    {'icon': Icons.carpenter_outlined,             'label': 'Carpentry'},
    {'icon': Icons.pest_control_outlined,          'label': 'Pest Control'},
  ];

  @override
  Widget build(BuildContext context) {
    final navCubit = context.read<NavCubit>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: HomeHeader(
                  onProfileTap: () => navCubit.setTab(3),
                ),
              ),
            ),

            // ── Search bar (taps to Services tab) ───────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: HomeSearchBar(
                  onTap: () => navCubit.setTab(1),
                ),
              ),
            ),

            // ── Banner ───────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: HomePromoBanner(
                  onBookTap: () => navCubit.setTab(1),
                ),
              ),
            ),

            // ── Categories ───────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: HomeSectionHeader(
                  title: 'Categories',
                  onActionTap: () => navCubit.setTab(1),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: HomeCategoriesList(
                categories: _categories,
                onCategoryTap: (category) =>
                    navCubit.openServicesCategory(category),
              ),
            ),

            // ── Popular Services ──────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: HomeSectionHeader(
                  title: 'Popular Services',
                  onActionTap: () => navCubit.setTab(1),
                ),
              ),
            ),
            BlocBuilder<ServicesBloc, ServicesState>(
              builder: (context, state) {
                if (state is ServicesLoading || state is ServicesInitial) {
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  );
                }
                if (state is ServicesError) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        state.message,
                        style: const TextStyle(color: AppColors.textMid),
                      ),
                    ),
                  );
                }
                if (state is ServicesLoaded) {
                  final featured = state.services
                      .where((s) => s.isFeatured == true)
                      .toList();
                  final items = featured.isNotEmpty
                      ? featured
                      : state.services.take(3).toList();

                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, i) => Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                        child: HomeServiceCard(service: items[i]),
                      ),
                      childCount: items.length,
                    ),
                  );
                }
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
