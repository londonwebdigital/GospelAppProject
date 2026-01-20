import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/demo_content.dart';
import '../state/app_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  final List<String> _selectedTopics = [];
  String _selectedNeed = demoNeeds.first;
  String _selectedPace = demoPaces.first;
  bool _notifications = false;

  int _pageIndex = 0;

  void _next() {
    if (_pageIndex < 4) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  Future<void> _finish() async {
    final state = context.read<AppState>();
    await state.updateTopics(_selectedTopics);
    await state.updateNeeds(_selectedNeed);
    await state.updatePace(_selectedPace);
    await state.updateNotifications(_notifications);
    await state.setOnboarded();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Step ${_pageIndex + 1} of 5', style: Theme.of(context).textTheme.bodySmall),
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  )
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) => setState(() => _pageIndex = index),
                children: [
                  _WelcomeStep(onNext: _next),
                  _TopicsStep(
                    selected: _selectedTopics,
                    onToggle: (topic) {
                      setState(() {
                        if (_selectedTopics.contains(topic)) {
                          _selectedTopics.remove(topic);
                        } else {
                          _selectedTopics.add(topic);
                        }
                      });
                    },
                    onNext: _next,
                  ),
                  _NeedsStep(
                    selected: _selectedNeed,
                    onSelect: (need) => setState(() => _selectedNeed = need),
                    onNext: _next,
                  ),
                  _PaceStep(
                    selected: _selectedPace,
                    onSelect: (pace) => setState(() => _selectedPace = pace),
                    onNext: _next,
                  ),
                  _NotificationsStep(
                    enabled: _notifications,
                    onToggle: (value) => setState(() => _notifications = value),
                    onFinish: _finish,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: 'You’re not alone.',
      body: 'Bridge is a calm companion for people seeking clarity and purpose. You control how much is revealed.',
      actionText: 'Continue',
      onAction: onNext,
    );
  }
}

class _TopicsStep extends StatelessWidget {
  const _TopicsStep({required this.selected, required this.onToggle, required this.onNext});

  final List<String> selected;
  final void Function(String) onToggle;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: 'Which topics feel present?',
      bodyWidget: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: demoTopics
            .map((topic) => FilterChip(
                  label: Text(topic),
                  selected: selected.contains(topic),
                  onSelected: (_) => onToggle(topic),
                ))
            .toList(),
      ),
      actionText: 'Next',
      onAction: onNext,
    );
  }
}

class _NeedsStep extends StatelessWidget {
  const _NeedsStep({required this.selected, required this.onSelect, required this.onNext});

  final String selected;
  final void Function(String) onSelect;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: 'What do you need most right now?',
      bodyWidget: Wrap(
        spacing: 8,
        children: demoNeeds
            .map((need) => ChoiceChip(
                  label: Text(need),
                  selected: selected == need,
                  onSelected: (_) => onSelect(need),
                ))
            .toList(),
      ),
      actionText: 'Next',
      onAction: onNext,
    );
  }
}

class _PaceStep extends StatelessWidget {
  const _PaceStep({required this.selected, required this.onSelect, required this.onNext});

  final String selected;
  final void Function(String) onSelect;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: 'Choose your pace',
      bodyWidget: Column(
        children: demoPaces
            .map((pace) => RadioListTile(
                  value: pace,
                  groupValue: selected,
                  onChanged: (_) => onSelect(pace),
                  title: Text(pace),
                  subtitle: Text(
                    pace == 'Gentle'
                        ? 'Short, soft steps'
                        : pace == 'Balanced'
                            ? 'Steady rhythm'
                            : 'Longer reflections',
                  ),
                ))
            .toList(),
      ),
      actionText: 'Next',
      onAction: onNext,
    );
  }
}

class _NotificationsStep extends StatelessWidget {
  const _NotificationsStep({required this.enabled, required this.onToggle, required this.onFinish});

  final bool enabled;
  final void Function(bool) onToggle;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: 'Gentle reminders?',
      bodyWidget: Column(
        children: [
          const Text('Optional reminders will be added later. You can change this anytime.'),
          const SizedBox(height: 16),
          SwitchListTile(
            value: enabled,
            onChanged: onToggle,
            title: const Text('Enable reminders (placeholder)'),
          ),
        ],
      ),
      actionText: 'Start',
      onAction: onFinish,
    );
  }
}

class _StepShell extends StatelessWidget {
  const _StepShell({
    required this.title,
    this.body,
    this.bodyWidget,
    required this.actionText,
    required this.onAction,
  });

  final String title;
  final String? body;
  final Widget? bodyWidget;
  final String actionText;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          if (body != null) Text(body!, style: Theme.of(context).textTheme.bodyLarge),
          if (bodyWidget != null) ...[
            const SizedBox(height: 16),
            bodyWidget!,
          ],
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onAction,
              child: Text(actionText),
            ),
          ),
        ],
      ),
    );
  }
}
