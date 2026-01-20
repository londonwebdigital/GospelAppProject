import 'dart:async';
import 'package:flutter/material.dart';

class CalmTimerSheet extends StatefulWidget {
  const CalmTimerSheet({super.key});

  @override
  State<CalmTimerSheet> createState() => _CalmTimerSheetState();
}

class _CalmTimerSheetState extends State<CalmTimerSheet> {
  static const int totalSeconds = 60;
  int _remaining = totalSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining <= 1) {
        timer.cancel();
      }
      setState(() => _remaining = (_remaining - 1).clamp(0, totalSeconds));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inhale = _remaining % 8 < 4;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Calm your mind', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text('${_remaining}s', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 12),
          Text(inhale ? 'Inhale slowly (4)' : 'Exhale softly (4)'),
          const SizedBox(height: 16),
          const Text('Notice your breath. You are safe in this moment.'),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          )
        ],
      ),
    );
  }
}
