import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_states.dart';
import '../../core/widgets/app_text_field.dart';
import '../../models/car.dart';
import '../../navigation/app_routes.dart';
import '../../navigation/app_bottom_navigation.dart';

class BookingRequestScreen extends StatefulWidget {
  const BookingRequestScreen({super.key, this.car});
  final Car? car;
  @override
  State<BookingRequestScreen> createState() => _BookingRequestScreenState();
}

class _BookingRequestScreenState extends State<BookingRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _submitted = false;

  Car get car => widget.car ?? sampleCars.first;
  int get _days => _startDate == null || _endDate == null ? 0 : _endDate!.difference(_startDate!).inDays + 1;
  int get _total => _days * car.price;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _selectDate({required bool start}) async {
    final selected = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)), initialDate: start ? (_startDate ?? DateTime.now()) : (_endDate ?? _startDate ?? DateTime.now()));
    if (selected == null) return;
    setState(() {
      if (start) {
        _startDate = selected;
        if (_endDate != null && _endDate!.isBefore(selected)) _endDate = null;
      } else {
        _endDate = selected;
      }
    });
  }

  String _dateLabel(DateTime? date) => date == null ? 'Select date' : '${date.day}/${date.month}/${date.year}';

  void _submit() {
    if (_formKey.currentState?.validate() != true || _startDate == null || _endDate == null || _endDate!.isBefore(_startDate!)) {
      setState(() {});
      return;
    }
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return Scaffold(appBar: const GoRentAppBar(title: 'Request sent'), body: PageContainer(child: EmptyState(title: 'Request preview created', message: 'This is a demo confirmation only. No booking was submitted to a backend.', actionLabel: 'Go to renter dashboard', onAction: () => Navigator.pushReplacementNamed(context, AppRoutes.renterDashboard))));
    }
    return Scaffold(
      appBar: const GoRentAppBar(title: 'Request booking'),
      body: PageContainer(child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Choose your dates and send a request to the owner.'), const SizedBox(height: AppSpacing.lg),
        AppCard(child: Row(children: [Container(width: 72, height: 62, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.directions_car)), const SizedBox(width: AppSpacing.md), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Selected car', style: TextStyle(fontSize: 12)), Text(car.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)), Text('\$${car.price}/day')]))])),
        const SizedBox(height: AppSpacing.lg), const SectionHeading(title: 'Rental dates'), const SizedBox(height: AppSpacing.sm),
        Row(children: [Expanded(child: _DateField(label: 'Start date', value: _dateLabel(_startDate), onTap: () => _selectDate(start: true))), const SizedBox(width: AppSpacing.sm), Expanded(child: _DateField(label: 'End date', value: _dateLabel(_endDate), onTap: () => _selectDate(start: false)))]),
        if (_startDate == null || _endDate == null) const Padding(padding: EdgeInsets.only(top: 8), child: Text('Start and end dates are required.', style: TextStyle(color: Colors.red))),
        if (_startDate != null && _endDate != null && _endDate!.isBefore(_startDate!)) const Padding(padding: EdgeInsets.only(top: 8), child: Text('End date cannot be before start date.', style: TextStyle(color: Colors.red))),
        const SizedBox(height: AppSpacing.lg),
        AppTextField(label: 'Message to owner', hint: 'Tell the owner about your trip...', controller: _messageController, textInputAction: TextInputAction.newline, validator: (value) => value == null || value.trim().isEmpty ? 'Please add a message for the owner.' : null),
        const SizedBox(height: AppSpacing.lg),
        AppCard(child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Estimated total'), Text(_days == 0 ? 'Select dates to calculate' : '$_days day${_days == 1 ? '' : 's'} × \$${car.price}', style: const TextStyle(fontSize: 12))])), Text(_days == 0 ? '\$0' : '\$$_total', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: Theme.of(context).colorScheme.primary))])),
        const SizedBox(height: AppSpacing.lg), AppButton(label: 'Submit booking request', onPressed: _submit), const SizedBox(height: AppSpacing.sm), AppButton(label: 'Cancel', secondary: true, onPressed: () => Navigator.pop(context)),
      ]))),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.value, required this.onTap});
  final String label;
  final String value;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(12), child: InputDecorator(decoration: InputDecoration(labelText: label, suffixIcon: const Icon(Icons.calendar_today_outlined)), child: Text(value)));
}

class RenterDashboardScreen extends StatelessWidget { const RenterDashboardScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'My bookings'), bottomNavigationBar: const AppBottomNavigation(index: 2), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Track your upcoming and past trips.'), const SizedBox(height: AppSpacing.lg), const AppCard(child: ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.calendar_today), title: const Text('No upcoming bookings'), subtitle: const Text('Your booking requests will appear here.'))]))); }
