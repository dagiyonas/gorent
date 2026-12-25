import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_states.dart';
import '../../core/widgets/app_text_field.dart';
import '../../navigation/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() { _email.dispose(); _password.dispose(); super.dispose(); }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) setState(() { _loading = false; _error = 'Login is a UI preview. Authentication is not connected yet.'; });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const GoRentAppBar(title: 'GoRent'),
    body: PageContainer(child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Center(child: GoRentLogo()),
      const SizedBox(height: AppSpacing.xl),
      Text('Welcome back', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: AppSpacing.sm),
      const Text('Sign in to manage your GoRent trips.'),
      const SizedBox(height: AppSpacing.xl),
      AppTextField(label: 'Email address', hint: 'you@example.com', controller: _email, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next, validator: _emailValidator),
      const SizedBox(height: AppSpacing.md),
      AppTextField(label: 'Password', controller: _password, obscureText: _obscure, textInputAction: TextInputAction.done, onFieldSubmitted: (_) => _submit(), validator: _passwordValidator, suffixIcon: IconButton(tooltip: _obscure ? 'Show password' : 'Hide password', onPressed: () => setState(() => _obscure = !_obscure), icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined))),
      Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset will be available when authentication is connected.'))), child: const Text('Forgot password?'))),
      if (_loading) const Padding(padding: EdgeInsets.symmetric(vertical: AppSpacing.md), child: LoadingState(label: 'Signing in...')),
      if (_error != null) _AuthError(message: _error!),
      AppButton(label: 'Login', onPressed: _loading ? null : _submit),
      const SizedBox(height: AppSpacing.md),
      Center(child: TextButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.register), child: const Text('New to GoRent? Create an account'))),
      Center(child: TextButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false), child: const Text('Back to home'))),
    ]))),
  );
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, this.initialOwner = false});
  final bool initialOwner;
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _role;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.initialOwner) _role = 'Owner';
  }

  @override
  void dispose() { _name.dispose(); _email.dispose(); _password.dispose(); _confirm.dispose(); super.dispose(); }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) setState(() { _loading = false; _error = 'Registration is a UI preview. Duplicate email checks need an authentication service.'; });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const GoRentAppBar(title: 'GoRent'),
    body: PageContainer(child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Center(child: GoRentLogo()),
      const SizedBox(height: AppSpacing.xl),
      Text('Create your account', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: AppSpacing.sm),
      const Text('Start renting or sharing cars in your area.'),
      const SizedBox(height: AppSpacing.lg),
      AppTextField(label: 'Full name', hint: 'Your name', controller: _name, textCapitalization: TextCapitalization.words, textInputAction: TextInputAction.next, validator: (value) => value == null || value.trim().isEmpty ? 'Enter your full name' : null),
      const SizedBox(height: AppSpacing.md),
      AppTextField(label: 'Email address', hint: 'you@example.com', controller: _email, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next, validator: _emailValidator),
      const SizedBox(height: AppSpacing.md),
      AppTextField(label: 'Password', controller: _password, obscureText: _obscure, textInputAction: TextInputAction.next, validator: _passwordValidator, suffixIcon: IconButton(tooltip: _obscure ? 'Show password' : 'Hide password', onPressed: () => setState(() => _obscure = !_obscure), icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined))),
      const SizedBox(height: AppSpacing.md),
      AppTextField(label: 'Confirm password', controller: _confirm, obscureText: _obscure, textInputAction: TextInputAction.done, validator: (value) { if (value == null || value.isEmpty) return 'Confirm your password'; if (value != _password.text) return 'Passwords do not match'; return null; }),
      const SizedBox(height: AppSpacing.lg),
      Text('I want to join as a', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: AppSpacing.sm),
      FormField<String>(validator: (_) => _role == null ? 'Choose renter or owner' : null, builder: (field) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Expanded(child: _RoleChoice(title: 'Renter', subtitle: 'Find a car', icon: Icons.directions_car_outlined, selected: _role == 'Renter', onTap: () => setState(() { _role = 'Renter'; field.didChange(_role); field.validate(); }))), const SizedBox(width: AppSpacing.sm), Expanded(child: _RoleChoice(title: 'Owner', subtitle: 'Share your car', icon: Icons.key_outlined, selected: _role == 'Owner', onTap: () => setState(() { _role = 'Owner'; field.didChange(_role); field.validate(); }))) ]),
        if (field.hasError) Padding(padding: const EdgeInsets.only(left: 12, top: 6), child: Text(field.errorText!, style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12))),
      ])),
      const SizedBox(height: AppSpacing.md),
      if (_loading) const Padding(padding: EdgeInsets.symmetric(vertical: AppSpacing.md), child: LoadingState(label: 'Creating account...')),
      if (_error != null) _AuthError(message: _error!),
      AppButton(label: 'Register', onPressed: _loading ? null : _submit),
      const SizedBox(height: AppSpacing.md),
      Center(child: TextButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.login), child: const Text('Already have an account? Login'))),
      Center(child: TextButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false), child: const Text('Back to home'))),
    ]))),
  );
}

String? _emailValidator(String? value) {
  if (value == null || value.trim().isEmpty) return 'Enter your email address';
  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim())) return 'Enter a valid email address';
  return null;
}

String? _passwordValidator(String? value) {
  if (value == null || value.isEmpty) return 'Enter your password';
  if (value.length < 8) return 'Use at least 8 characters';
  return null;
}

class _RoleChoice extends StatelessWidget {
  const _RoleChoice({required this.title, required this.subtitle, required this.icon, required this.selected, required this.onTap});
  final String title, subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(button: true, selected: selected, child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(AppSpacing.radius), child: AnimatedContainer(duration: const Duration(milliseconds: 160), constraints: const BoxConstraints(minHeight: 104), padding: const EdgeInsets.all(AppSpacing.md), decoration: BoxDecoration(color: selected ? colors.primaryContainer : colors.surface, borderRadius: BorderRadius.circular(AppSpacing.radius), border: Border.all(color: selected ? colors.primary : colors.outlineVariant, width: selected ? 2 : 1)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: colors.primary), const SizedBox(height: 6), Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), Text(subtitle, style: Theme.of(context).textTheme.bodySmall)]))));
  }
}

class _AuthError extends StatelessWidget {
  const _AuthError({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Container(width: double.infinity, margin: const EdgeInsets.only(bottom: AppSpacing.md), padding: const EdgeInsets.all(AppSpacing.md), decoration: BoxDecoration(color: Theme.of(context).colorScheme.errorContainer, borderRadius: BorderRadius.circular(12)), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.info_outline, color: Theme.of(context).colorScheme.onErrorContainer), const SizedBox(width: AppSpacing.sm), Expanded(child: Text(message, style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer)))]));
}
