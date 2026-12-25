import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.label, this.hint, this.obscureText = false});
  final String label;
  final String? hint;
  final bool obscureText;
  @override
  Widget build(BuildContext context) => TextField(obscureText: obscureText, decoration: InputDecoration(labelText: label, hintText: hint));
}
