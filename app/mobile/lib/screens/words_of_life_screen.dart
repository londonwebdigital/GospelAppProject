import 'package:flutter/material.dart';

class WordsOfLifeScreen extends StatefulWidget {
  const WordsOfLifeScreen({super.key});

  @override
  State<WordsOfLifeScreen> createState() => _WordsOfLifeScreenState();
}

class _WordsOfLifeScreenState extends State<WordsOfLifeScreen> {
  bool _showBible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Words of Life')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ancient Wisdom and Timeless Truth have guided people for generations. You choose how much to see.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            const Text('“Let your heart be steady; you are not alone in this step.”'),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => setState(() => _showBible = !_showBible),
              child: Text(_showBible ? 'Hide Bible reference' : 'Show Bible reference'),
            ),
            if (_showBible) ...[
              const SizedBox(height: 12),
              const Text('Bible (Isaiah 41:10): “Do not fear, for I am with you.”'),
              const SizedBox(height: 12),
              const Text('Optional framing: You are not alone; God is near and present.'),
            ]
          ],
        ),
      ),
    );
  }
}
