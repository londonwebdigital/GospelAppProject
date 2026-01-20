import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/demo_content.dart';
import '../state/app_state.dart';
import '../widgets/reveal_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Your pace', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: demoPaces
                .map((pace) => ChoiceChip(
                      label: Text(pace),
                      selected: state.pace == pace,
                      onSelected: (_) => state.updatePace(pace),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          Text('Needs', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: demoNeeds
                .map((need) => ChoiceChip(
                      label: Text(need),
                      selected: state.needs == need,
                      onSelected: (_) => state.updateNeeds(need),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          Text('Topics', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: demoTopics
                .map((topic) => FilterChip(
                      label: Text(topic),
                      selected: state.topics.contains(topic),
                      onSelected: (_) {
                        final updated = [...state.topics];
                        if (updated.contains(topic)) {
                          updated.remove(topic);
                        } else {
                          updated.add(topic);
                        }
                        state.updateTopics(updated);
                      },
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            value: state.notificationsEnabled,
            onChanged: (value) => state.updateNotifications(value),
            title: const Text('Gentle reminders (placeholder)'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => showModalBottomSheet(
              context: context,
              showDragHandle: true,
              builder: (_) => const RevealSheet(),
            ),
            child: const Text('Reveal System'),
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text('Support'),
            subtitle: const Text('If you are in crisis, you are not alone.'),
            onTap: () => _showInfo(context, 'Support', 'If you are in immediate danger, contact emergency services or a trusted person.'),
          ),
          ListTile(
            title: const Text('Privacy'),
            onTap: () => _showInfo(context, 'Privacy', 'Your journal stays on-device in demo mode. We never log raw journal text.'),
          ),
          ListTile(
            title: const Text('Terms'),
            onTap: () => _showInfo(context, 'Terms', 'Bridge is a support tool and not a replacement for professional care.'),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }
}
