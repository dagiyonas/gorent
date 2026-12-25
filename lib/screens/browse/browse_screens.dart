import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/car_card.dart';
import '../../models/car.dart';
import '../../navigation/app_bottom_navigation.dart';
import '../../navigation/app_routes.dart';

class BrowseScreen extends StatelessWidget { const BrowseScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'Browse cars'), bottomNavigationBar: const AppBottomNavigation(index: 1), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Explore vehicles available from local owners.'), const SizedBox(height: AppSpacing.md), const AppTextField(label: 'Where do you need a car?', hint: 'City or airport'), const SizedBox(height: AppSpacing.lg), const SectionHeading(title: 'Available cars'), const SizedBox(height: AppSpacing.sm), ...sampleCars.map((car) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: CarCard(car: car, onTap: () => Navigator.pushNamed(context, AppRoutes.carDetails))))]))); }
