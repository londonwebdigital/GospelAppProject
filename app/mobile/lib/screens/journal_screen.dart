import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../widgets/journal_entry_sheet.dart';
import '../utils/safety.dart';
import 'crisis_support_screen.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = context.watch<AppState>().entries;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal'),
        actions: [
          IconButton(
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              showDragHandle: true,
              builder: (_) => JournalEntrySheet(
                prompt: 'Write what feels real right now.',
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
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: entries.isEmpty
          ? const Center(child: Text('No entries yet. Start with a gentle reflection.'))
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: entries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111826),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF1F2937)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.mood, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(entry.text),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
