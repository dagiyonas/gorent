import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../navigation/app_bottom_navigation.dart';

class BookingRequestScreen extends StatelessWidget { const BookingRequestScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'Request booking'), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Choose your dates and send a request to the owner.'), const SizedBox(height: AppSpacing.lg), const AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Tesla Model 3', style: Theme.of(context).textTheme.titleLarge), const SizedBox(height: 8), const Text('Mar 12 – Mar 15 • Estimated total: \$222')])), const SizedBox(height: AppSpacing.lg), const AppButton(label: 'Send request')]))); }

class RenterDashboardScreen extends StatelessWidget { const RenterDashboardScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'My bookings'), bottomNavigationBar: const AppBottomNavigation(index: 2), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Track your upcoming and past trips.'), const SizedBox(height: AppSpacing.lg), const AppCard(child: ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.calendar_today), title: const Text('No upcoming bookings'), subtitle: const Text('Your booking requests will appear here.'))]))); }
