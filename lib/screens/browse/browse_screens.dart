import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_states.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/car_card.dart';
import '../../models/car.dart';
import '../../navigation/app_bottom_navigation.dart';
import '../../navigation/app_routes.dart';

enum _BrowseState { ready, loading, error }

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});
  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  final _locationController = TextEditingController();
  final _minPriceController = TextEditingController();
  final _maxPriceController = TextEditingController();
  String? _category;
  bool _filtersApplied = false;
  bool _compactCards = false;
  _BrowseState _state = _BrowseState.ready;

  @override
  void dispose() {
    _locationController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  List<Car> get _visibleCars {
    if (!_filtersApplied) return sampleCars;
    final query = _locationController.text.trim().toLowerCase();
    final min = int.tryParse(_minPriceController.text.trim());
    final max = int.tryParse(_maxPriceController.text.trim());
    return sampleCars.where((car) {
      return (query.isEmpty || car.location.toLowerCase().contains(query)) &&
          (min == null || car.price >= min) &&
          (max == null || car.price <= max) &&
          (_category == null || car.category == _category);
    }).toList();
  }

  void _applyFilters() => setState(() => _filtersApplied = true);

  void _resetFilters() {
    _locationController.clear();
    _minPriceController.clear();
    _maxPriceController.clear();
    setState(() {
      _category = null;
      _filtersApplied = false;
      _state = _BrowseState.ready;
    });
  }

  void _openFilters() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.lg, AppSpacing.page, MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text('Filter cars', style: Theme.of(context).textTheme.titleLarge)), IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close))]),
            const SizedBox(height: AppSpacing.md),
            Row(children: [Expanded(child: AppTextField(label: 'Minimum price', hint: '\$0', controller: _minPriceController, keyboardType: TextInputType.number)), const SizedBox(width: AppSpacing.sm), Expanded(child: AppTextField(label: 'Maximum price', hint: '\$200', controller: _maxPriceController, keyboardType: TextInputType.number))]),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(value: _category, decoration: const InputDecoration(labelText: 'Category'), items: const [DropdownMenuItem(value: 'Sedan', child: Text('Sedan')), DropdownMenuItem(value: 'SUV', child: Text('SUV')), DropdownMenuItem(value: 'Compact', child: Text('Compact'))], onChanged: (value) => setSheetState(() => _category = value)),
            const SizedBox(height: AppSpacing.md),
            Row(children: [Expanded(child: AppButton(label: 'Reset', secondary: true, onPressed: () { _resetFilters(); Navigator.pop(context); })), const SizedBox(width: AppSpacing.sm), Expanded(child: AppButton(label: 'Apply filters', onPressed: () { _applyFilters(); Navigator.pop(context); }))]),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cars = _visibleCars;
    return Scaffold(
      appBar: GoRentAppBar(title: 'Browse cars', actions: [PopupMenuButton<String>(onSelected: (value) => setState(() => _state = value == 'loading' ? _BrowseState.loading : value == 'error' ? _BrowseState.error : _BrowseState.ready), itemBuilder: (context) => const [PopupMenuItem(value: 'ready', child: Text('Show cars')), PopupMenuItem(value: 'loading', child: Text('Preview loading state')), PopupMenuItem(value: 'error', child: Text('Preview error state'))])]),
      bottomNavigationBar: const AppBottomNavigation(index: 1),
      body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Addis Ababa', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSpacing.xs), const Text('Find a car from a local owner for your next trip.'), const SizedBox(height: AppSpacing.md),
        AppTextField(label: 'Search by location', hint: 'Bole, Kazanchis, Piassa...', controller: _locationController, suffixIcon: const Icon(Icons.search), onFieldSubmitted: (_) => _applyFilters()),
        const SizedBox(height: AppSpacing.sm),
        Row(children: [Expanded(child: OutlinedButton.icon(onPressed: _openFilters, icon: const Icon(Icons.tune), label: const Text('Filters'))), const SizedBox(width: AppSpacing.sm), Expanded(child: DropdownButtonFormField<String>(value: 'Recommended', decoration: const InputDecoration(labelText: 'Sort by'), items: const [DropdownMenuItem(value: 'Recommended', child: Text('Recommended')), DropdownMenuItem(value: 'Price', child: Text('Lowest price'))], onChanged: (_) {}))]),
        const SizedBox(height: AppSpacing.lg),
        SectionHeading(title: '${cars.length} cars available', action: IconButton(tooltip: 'Switch layout', onPressed: () => setState(() => _compactCards = !_compactCards), icon: Icon(_compactCards ? Icons.view_agenda_outlined : Icons.view_list_outlined))),
        const SizedBox(height: AppSpacing.sm),
        if (_state == _BrowseState.loading) const SizedBox(height: 220, child: LoadingState(label: 'Loading preview cars...'))
        else if (_state == _BrowseState.error) SizedBox(height: 220, child: ErrorState(onRetry: () => setState(() => _state = _BrowseState.ready)))
        else if (cars.isEmpty) SizedBox(height: 280, child: EmptyState(title: 'No cars found', message: 'Try a different location, price range, or category.', actionLabel: 'Reset filters', onAction: _resetFilters))
        else ...cars.map((car) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: CarCard(car: car, compact: _compactCards, onTap: () => Navigator.pushNamed(context, AppRoutes.carDetails, arguments: car)))),
        const SizedBox(height: AppSpacing.md),
        AppCard(child: Row(children: [const Icon(Icons.info_outline), const SizedBox(width: AppSpacing.sm), Expanded(child: Text(_filtersApplied ? 'Filters are applied to temporary preview data.' : 'Prices and availability shown are temporary preview data.'))])),
      ])),
    );
  }
}
