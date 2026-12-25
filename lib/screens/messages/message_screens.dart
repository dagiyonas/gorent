import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_shell.dart';
import '../../navigation/app_bottom_navigation.dart';
import '../../navigation/app_routes.dart';

class MessagesInboxScreen extends StatelessWidget { const MessagesInboxScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'Messages'), bottomNavigationBar: const AppBottomNavigation(index: 3), body: PageContainer(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Chat with owners and renters about your trips.'), const SizedBox(height: AppSpacing.lg), InkWell(onTap: () => Navigator.pushNamed(context, AppRoutes.conversation), child: const AppCard(child: ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(child: Icon(Icons.person)), title: Text('Alex, Tesla Model 3'), subtitle: Text('Hi! The car is ready for your trip.'), trailing: Icon(Icons.chevron_right))))]))); }
class ConversationScreen extends StatelessWidget { const ConversationScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: const GoRentAppBar(title: 'Alex'), body: Column(children: [const Expanded(child: Padding(padding: EdgeInsets.all(AppSpacing.page), child: Align(alignment: Alignment.topLeft, child: AppCard(child: Text('Hi! The Tesla is available for your requested dates.'))))), SafeArea(child: Padding(padding: const EdgeInsets.all(AppSpacing.md), child: Row(children: [const Expanded(child: TextField(decoration: InputDecoration(hintText: 'Write a message'))), const SizedBox(width: 8), IconButton.filled(onPressed: () {}, icon: const Icon(Icons.send))])))])); }
