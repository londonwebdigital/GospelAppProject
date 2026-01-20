import 'package:flutter/material.dart';
import '../data/demo_content.dart';

class PathsScreen extends StatelessWidget {
  const PathsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paths')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: demoPaths.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final path = demoPaths[index];
          final isUnlocked = path['isUnlocked'] as bool;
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
                Text(path['title'] as String, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(path['description'] as String),
                const SizedBox(height: 12),
                if (isUnlocked)
                  FilledButton(
                    onPressed: () {
                      final day = (path['days'] as List).first;
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(day['title'] as String),
                          content: Text(day['body'] as String),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
                          ],
                        ),
                      );
                    },
                    child: const Text('Start Day 1'),
                  )
                else
                  const Text('Coming soon', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}
