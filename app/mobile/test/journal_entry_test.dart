import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bridge_mobile/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('adds journal entry', () async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.load();

    await state.addEntry(
      JournalEntry(
        id: '1',
        createdAt: DateTime(2026, 1, 1),
        mood: 'Okay',
        text: 'A gentle test entry',
      ),
    );

    expect(state.entries.length, 1);
    expect(state.entries.first.text, 'A gentle test entry');
  });
}
