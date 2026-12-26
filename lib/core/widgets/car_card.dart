import 'package:flutter/material.dart';
import '../../models/car.dart';
import '../constants/app_spacing.dart';
import 'app_card.dart';
import 'app_status_badge.dart';

class CarCard extends StatelessWidget {
  const CarCard({super.key, required this.car, this.onTap, this.showDetailsButton = true, this.compact = false});
  final Car car;
  final VoidCallback? onTap;
  final bool showDetailsButton;
  final bool compact;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(AppSpacing.radius),
    child: AppCard(child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: compact ? 78 : 94, height: compact ? 68 : 78, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.directions_car, size: 42)),
      const SizedBox(width: AppSpacing.md),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Text(car.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))), const SizedBox(width: 6), AppStatusBadge(label: car.status)]),
        const SizedBox(height: 5), Text('${car.year} • ${car.location}'), const SizedBox(height: 7),
        Row(children: [Expanded(child: Text('\$${car.price}/day', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800))), if (showDetailsButton) TextButton(onPressed: onTap, child: const Text('View details'))]),
      ]))
    ])),
  );
}
