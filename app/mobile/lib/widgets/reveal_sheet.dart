import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../screens/words_of_life_screen.dart';

class RevealSheet extends StatelessWidget {
  const RevealSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reveal System', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          _RevealOption(
            title: 'Level 0 — Wisdom only',
            subtitle: 'Neutral language, calm guidance.',
            selected: state.revealLevel == 0,
            onTap: () => state.updateRevealLevel(0),
          ),
          _RevealOption(
            title: 'Level 1 — Timeless Truth',
            subtitle: 'Still neutral, slightly deeper.',
            selected: state.revealLevel == 1,
            onTap: () => state.updateRevealLevel(1),
          ),
          _RevealOption(
            title: 'Level 2 — Words of Life',
            subtitle: 'Soft source hint. Bible name only if you tap.',
            selected: state.revealLevel == 2,
            onTap: () => state.updateRevealLevel(2),
          ),
          _RevealOption(
            title: 'Level 3 — Full',
            subtitle: 'Full Bible references and optional Jesus framing.',
            selected: state.revealLevel == 3,
            onTap: () => state.updateRevealLevel(3),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WordsOfLifeScreen()),
              );
            },
            child: const Text('Show me the original words'),
          )
        ],
      ),
    );
  }
}

class _RevealOption extends StatelessWidget {
  const _RevealOption({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(selected ? Icons.radio_button_checked : Icons.radio_button_unchecked),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }
}
