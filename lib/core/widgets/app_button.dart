import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.label, this.onPressed, this.secondary = false, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final bool secondary;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final child = icon == null ? Text(label) : Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon), const SizedBox(width: 8), Text(label)]);
    return SizedBox(width: double.infinity, child: secondary ? OutlinedButton(onPressed: onPressed, child: child) : ElevatedButton(onPressed: onPressed, child: child));
  }
}
