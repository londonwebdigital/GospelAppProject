import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/demo_content.dart';
import '../state/app_state.dart';
import '../widgets/reveal_sheet.dart';
import '../widgets/calm_timer_sheet.dart';
import '../widgets/journal_entry_sheet.dart';
import '../utils/safety.dart';
import 'crisis_support_screen.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  String _revealBody(int level) {
    final reveal = demoDailyMessage['reveal'] as Map<String, dynamic>;
    if (level <= 0) return reveal['level0'] as String;
    if (level == 1) return reveal['level1'] as String;
    if (level == 2) return reveal['level2'] as String;
    return reveal['level3'] as String;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final message = _revealBody(state.revealLevel);
    final prompt = demoDailyMessage['reflectionPrompt'] as String;

    return Scaffold(
      appBar: AppBar(title: const Text('Today')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(demoDailyMessage['title'] as String, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(message),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => showModalBottomSheet(
                    context: context,
                    showDragHandle: true,
                    builder: (_) => const RevealSheet(),
                  ),
                  child: const Text('Where does this wisdom come from?'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Reflection', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(prompt),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          showDragHandle: true,
                          builder: (_) => JournalEntrySheet(
                            prompt: prompt,
                            showTimer: true,
                            onSave: (text, mood) async {
                              if (text.isEmpty) return;
                              if (isCrisisText(text)) {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const CrisisSupportScreen()),
                                );
                                return;
                              }
                              final entry = JournalEntry(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                createdAt: DateTime.now(),
                                mood: mood,
                                text: text,
                              );
                              await context.read<AppState>().addEntry(entry);
                            },
                          ),
                        ),
                        child: const Text('Write for 1 minute'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          builder: (_) => const CalmTimerSheet(),
                        ),
                        child: const Text('Calm my mind (60s)'),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111826),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1F2937)),
      ),
      child: child,
    );
  }
}
