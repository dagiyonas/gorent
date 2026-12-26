import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_status_badge.dart';
import '../../models/car.dart';
import '../../navigation/app_routes.dart';

class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({super.key, this.car});
  final Car? car;

  @override
  Widget build(BuildContext context) {
    final selectedCar = car ?? sampleCars.first;
    return Scaffold(
      appBar: const GoRentAppBar(title: 'Car details'),
      body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 210, width: double.infinity, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.directions_car, size: 88)),
        const SizedBox(height: AppSpacing.lg),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Text(selectedCar.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800))), AppStatusBadge(label: selectedCar.status)]),
        const SizedBox(height: AppSpacing.xs), Text('${selectedCar.year} • ${selectedCar.category} • ${selectedCar.location}'),
        const SizedBox(height: AppSpacing.md),
        Row(children: [Text('\$${selectedCar.price}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800)), const SizedBox(width: 5), const Text('per day')]),
        const SizedBox(height: AppSpacing.md),
        AppCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [_Fact(icon: Icons.people_outline, label: '${selectedCar.seats} seats'), _Fact(icon: Icons.settings_outlined, label: selectedCar.transmission), _Fact(icon: Icons.star, label: '${selectedCar.rating} (${selectedCar.reviewCount})')])),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeading(title: 'About this car'), const SizedBox(height: AppSpacing.sm), Text(selectedCar.description, style: const TextStyle(height: 1.5)),
        const SizedBox(height: AppSpacing.lg), const SectionHeading(title: 'Owner'), const SizedBox(height: AppSpacing.sm),
        AppCard(child: ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.person_outline)), title: Text(selectedCar.ownerName), subtitle: Text('Owner rating ${selectedCar.ownerRating} • Responds quickly'), trailing: const Icon(Icons.chevron_right))),
        const SizedBox(height: AppSpacing.lg), const SectionHeading(title: 'Reviews'), const SizedBox(height: AppSpacing.sm),
        AppCard(child: Row(children: [const Icon(Icons.star, color: Colors.amber), const SizedBox(width: AppSpacing.sm), Text('${selectedCar.rating} average rating', style: const TextStyle(fontWeight: FontWeight.w700)), const Spacer(), Text('${selectedCar.reviewCount} reviews')])),
        const SizedBox(height: AppSpacing.lg),
        AppButton(label: 'Request rental', icon: Icons.calendar_today_outlined, onPressed: () => Navigator.pushNamed(context, AppRoutes.bookingRequest, arguments: selectedCar)),
        const SizedBox(height: AppSpacing.sm), AppButton(label: 'Message owner', secondary: true, icon: Icons.chat_bubble_outline, onPressed: () => Navigator.pushNamed(context, AppRoutes.conversation)),
        const SizedBox(height: AppSpacing.lg), Text('Similar cars', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)), const SizedBox(height: AppSpacing.sm),
        ...sampleCars.where((item) => item.name != selectedCar.name).take(2).map((item) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: AppCard(child: Row(children: [const Icon(Icons.directions_car_outlined), const SizedBox(width: AppSpacing.sm), Expanded(child: Text(item.name)), Text('\$${item.price}/day')]))),
      ])),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Column(children: [Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 4), Text(label, style: const TextStyle(fontSize: 12))]);
}

class AddCarScreen extends StatelessWidget {
  const AddCarScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'Add a car'), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Create a temporary sample listing. Publishing is not connected yet.'), const SizedBox(height: AppSpacing.lg), const TextField(decoration: InputDecoration(labelText: 'Vehicle name')), const SizedBox(height: AppSpacing.md), const TextField(decoration: InputDecoration(labelText: 'Daily price')), const SizedBox(height: AppSpacing.lg), const AppButton(label: 'Save draft')]));
}
