import 'dart:async';
import 'package:flutter/material.dart';

class JournalEntrySheet extends StatefulWidget {
  const JournalEntrySheet({
    super.key,
    required this.prompt,
    required this.onSave,
    this.showTimer = false,
  });

  final String prompt;
  final void Function(String text, String mood) onSave;
  final bool showTimer;

  @override
  State<JournalEntrySheet> createState() => _JournalEntrySheetState();
}

class _JournalEntrySheetState extends State<JournalEntrySheet> {
  final TextEditingController _controller = TextEditingController();
  String _mood = 'Okay';
  int _remaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.showTimer) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remaining <= 1) {
          timer.cancel();
        }
        setState(() => _remaining = (_remaining - 1).clamp(0, 60));
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reflection', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(widget.prompt),
          if (widget.showTimer) ...[
            const SizedBox(height: 8),
            Text('Time remaining: ${_remaining}s'),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText: 'Write a few honest lines...'
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['Peaceful', 'Okay', 'Heavy', 'Anxious']
                .map((mood) => ChoiceChip(
                      label: Text(mood),
                      selected: _mood == mood,
                      onSelected: (_) => setState(() => _mood = mood),
                    ))
                .toList(),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                widget.onSave(_controller.text.trim(), _mood);
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          )
        ],
      ),
    );
  }
}
