import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

class PageContainer extends StatelessWidget {
  const PageContainer({super.key, required this.child, this.scrollable = true});
  final Widget child;
  final bool scrollable;
  @override
  Widget build(BuildContext context) {
    final padded = Padding(padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.md, AppSpacing.page, AppSpacing.xl), child: child);
    return SafeArea(child: scrollable ? SingleChildScrollView(child: padded) : padded);
  }
}

class SectionHeading extends StatelessWidget { const SectionHeading({super.key, required this.title, this.action}); final String title; final Widget? action; @override Widget build(BuildContext context) => Row(children: [Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700))), if (action != null) action!]); }

class GoRentLogo extends StatelessWidget { const GoRentLogo({super.key}); @override Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.directions_car_filled, color: Color(0xFF2498E8)), const SizedBox(width: 8), Text('GoRent', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))]); }

class GoRentAppBar extends StatelessWidget implements PreferredSizeWidget { const GoRentAppBar({super.key, required this.title, this.actions}); final String title; final List<Widget>? actions; @override Size get preferredSize => const Size.fromHeight(kToolbarHeight); @override Widget build(BuildContext context) => AppBar(title: Text(title), actions: actions); }
