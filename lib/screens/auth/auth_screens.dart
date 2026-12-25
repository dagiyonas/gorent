import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_shell.dart';
import '../../core/widgets/app_text_field.dart';
import '../../navigation/app_routes.dart';

class LoginScreen extends StatelessWidget { const LoginScreen({super.key}); @override Widget build(BuildContext context) => _AuthPage(title: 'Welcome back', prompt: 'Sign in to manage your GoRent trips.', action: 'Sign in', footer: 'New to GoRent? Create an account', onFooter: () => Navigator.pushNamed(context, AppRoutes.register)); }
class RegisterScreen extends StatelessWidget { const RegisterScreen({super.key}); @override Widget build(BuildContext context) => _AuthPage(title: 'Create your account', prompt: 'Start renting or sharing cars in your area.', action: 'Create account', footer: 'Already have an account? Sign in', onFooter: () => Navigator.pushNamed(context, AppRoutes.login)); }
class _AuthPage extends StatelessWidget { const _AuthPage({required this.title, required this.prompt, required this.action, required this.footer, required this.onFooter}); final String title, prompt, action, footer; final VoidCallback onFooter; @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'GoRent'), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: AppSpacing.sm), Text(prompt), const SizedBox(height: AppSpacing.xl), const AppTextField(label: 'Email address'), const SizedBox(height: AppSpacing.md), const AppTextField(label: 'Password', obscureText: true), const SizedBox(height: AppSpacing.lg), AppButton(label: action), TextButton(onPressed: onFooter, child: Text(footer))]))); }
