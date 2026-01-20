import 'package:flutter/material.dart';

class CrisisSupportScreen extends StatelessWidget {
  const CrisisSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crisis Support')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('You matter.', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            const Text(
              'If you are in immediate danger or feel unable to keep yourself safe, contact emergency services or a trusted person right now.',
            ),
            const SizedBox(height: 12),
            const Text('UK: Samaritans 116 123 (24/7)'),
            const SizedBox(height: 8),
            const Text('If you are outside the UK, use your local emergency number or crisis hotline.'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
