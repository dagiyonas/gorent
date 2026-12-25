import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_states.dart';
import '../../core/widgets/car_card.dart';
import '../../models/car.dart';
import '../../navigation/app_bottom_navigation.dart';
import '../../navigation/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.featuredCars = sampleCars});

  final List<Car> featuredCars;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: GoRentAppBar(
        title: 'GoRent',
        actions: [
          IconButton(
            tooltip: 'Sign in',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(index: 0),
      body: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GoRentLogo(),
            const SizedBox(height: AppSpacing.lg),
            Text('Find your perfect\nrental car', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, height: 1.08)),
            const SizedBox(height: AppSpacing.sm),
            Text('Trusted cars from local owners across Addis Ababa', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.md),
            Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.location_on_outlined, size: 19, color: colors.primary), const SizedBox(width: 5), Text('Addis Ababa, Ethiopia', style: TextStyle(color: colors.primary, fontWeight: FontWeight.w700))]),
            const SizedBox(height: AppSpacing.lg),
            AppButton(label: 'Search cars', icon: Icons.search, onPressed: () => Navigator.pushNamed(context, AppRoutes.browse)),
            const SizedBox(height: AppSpacing.sm),
            AppButton(label: 'Become an owner', secondary: true, icon: Icons.key_outlined, onPressed: () => Navigator.pushNamed(context, AppRoutes.register, arguments: true)),
            const SizedBox(height: AppSpacing.lg),
            _FeaturedPreview(),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeading(title: 'Popular pickup areas'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(spacing: 8, runSpacing: 8, children: ['Bole', 'Kazanchis', 'Piassa', 'Megenagna', 'CMC', 'Gerji'].map((area) => Chip(avatar: const Icon(Icons.location_on_outlined, size: 16), label: Text(area), visualDensity: VisualDensity.compact)).toList()),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeading(title: 'Why GoRent'),
            const SizedBox(height: AppSpacing.sm),
            const _Benefits(),
            const SizedBox(height: AppSpacing.xl),
            SectionHeading(title: 'Featured cars', action: TextButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.browse), child: const Text('See all'))),
            const SizedBox(height: AppSpacing.sm),
            if (featuredCars.isEmpty)
              EmptyState(title: 'No featured cars yet', message: 'Check back soon or browse all available cars.', actionLabel: 'Browse cars', onAction: () => Navigator.pushNamed(context, AppRoutes.browse))
            else
              ...featuredCars.take(3).map((car) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: CarCard(car: car, onTap: () => Navigator.pushNamed(context, AppRoutes.carDetails)))),
            const SizedBox(height: AppSpacing.sm),
            Text('Daily pricing is shown upfront. Final rates are set by each local owner.', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _FeaturedPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(height: 152, width: double.infinity, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSpacing.radius))), child: Stack(children: [const Center(child: Icon(Icons.directions_car_filled_outlined, size: 74)), Positioned(top: 12, left: 12, child: Chip(label: const Text('Featured in Addis'), visualDensity: VisualDensity.compact))])),
      Padding(padding: const EdgeInsets.all(AppSpacing.md), child: Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Find a car for your next trip', style: TextStyle(fontWeight: FontWeight.w700)), SizedBox(height: 4), Text('Flexible pickup · Local owners')])), Text('from ETB 2,500/day', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12))])),
    ]),
  );
}

class _Benefits extends StatelessWidget {
  const _Benefits();
  static const items = [
    (Icons.verified_user_outlined, 'Verified local owners'),
    (Icons.chat_bubble_outline, 'Direct owner messaging'),
    (Icons.payments_outlined, 'Transparent pricing'),
    (Icons.event_available_outlined, 'Flexible rental requests'),
  ];
  @override
  Widget build(BuildContext context) => Wrap(spacing: 10, runSpacing: 10, children: items.map((item) => SizedBox(width: (MediaQuery.sizeOf(context).width - AppSpacing.page * 2 - 10) / 2, child: AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(item.$1, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 8), Text(item.$2, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))])))).toList());
}
