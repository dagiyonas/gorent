import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.label, this.hint, this.obscureText = false, this.controller, this.validator, this.keyboardType, this.textInputAction, this.onFieldSubmitted, this.suffixIcon, this.textCapitalization = TextCapitalization.none});
  final String label;
  final String? hint;
  final bool obscureText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? suffixIcon;
  final TextCapitalization textCapitalization;
  @override
  Widget build(BuildContext context) => TextFormField(controller: controller, validator: validator, keyboardType: keyboardType, textInputAction: textInputAction, onFieldSubmitted: onFieldSubmitted, obscureText: obscureText, textCapitalization: textCapitalization, decoration: InputDecoration(labelText: label, hintText: hint, suffixIcon: suffixIcon));
}
