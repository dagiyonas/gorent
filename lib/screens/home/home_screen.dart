import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/car_card.dart';
import '../../models/car.dart';
import '../../navigation/app_bottom_navigation.dart';
import '../../navigation/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: const GoRentAppBar(title: 'GoRent'), bottomNavigationBar: const AppBottomNavigation(index: 0),
    body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Drive your next adventure', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: AppSpacing.sm), const Text('Find the right car from local hosts, wherever the road takes you.'), const SizedBox(height: AppSpacing.lg),
      AppButton(label: 'Browse cars', icon: Icons.search, onPressed: () => Navigator.pushNamed(context, AppRoutes.browse)), const SizedBox(height: AppSpacing.xl),
      const SectionHeading(title: 'Popular near you'), const SizedBox(height: AppSpacing.sm),
      ...sampleCars.take(2).map((car) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: CarCard(car: car, onTap: () => Navigator.pushNamed(context, AppRoutes.carDetails)))),
    ])),
  );
}
