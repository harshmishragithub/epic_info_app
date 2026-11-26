import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/all_services_entity.dart';
import '../widgets/service_widgets.dart';

class ServiceDetailScreen extends StatelessWidget {
  final AllServicesEntity service;
  const ServiceDetailScreen({super.key, required this.service});

  static const _reviews = [
    {'name': 'Priya S.', 'rating': '5', 'comment': 'Excellent work, very professional!'},
    {'name': 'Rahul M.', 'rating': '4', 'comment': 'Good service, came on time.'},
    {'name': 'Anjali K.', 'rating': '5', 'comment': 'Highly recommend, clean and tidy.'},
  ];

  static const _includes = [
    'Professional equipment',
    'Eco-friendly products',
    'Trained & verified staff',
    'Post-service cleanup',
  ];

  @override
  Widget build(BuildContext context) {
    final description = (service.description?.trim().isNotEmpty ?? false)
        ? service.description!
        : 'Our trained professionals deliver top-quality service using '
            'industry-grade equipment and eco-friendly products. '
            'Every booking is insured and comes with a satisfaction guarantee.';

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // ── App bar with hero image area ─────────────
          ServiceDetailAppBar(category: service.category),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          service.title ?? 'Service',
                          style: const TextStyle(
                            color: AppColors.textDark,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        service.price ?? '',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Meta chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ServiceMetaChip(
                        icon: Icons.star_rounded,
                        iconColor: AppColors.rating,
                        label: service.rating ?? '',
                      ),
                      ServiceMetaChip(
                        icon: Icons.access_time_rounded,
                        iconColor: AppColors.textMid,
                        label: service.duration ?? '',
                      ),
                      ServiceMetaChip(
                        icon: Icons.category_outlined,
                        iconColor: AppColors.primary,
                        label: service.category ?? '',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // About
                  const Text(
                    'About this service',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      color: AppColors.textMid,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // What's included
                  const ServiceIncludesSection(items: _includes),
                  const SizedBox(height: 24),

                  // Reviews
                  const Text(
                    'Customer Reviews',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._reviews.map((r) => ServiceReviewTile(review: r)),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ServiceBookBottomBar(
        price: service.price ?? '',
        onBookPressed: () => context.push(
          '/booking',
          extra: {
            'title': service.title,
            'category': service.category,
            'price': service.price,
          },
        ),
      ),
    );
  }
}
