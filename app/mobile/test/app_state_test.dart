import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bridge_mobile/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads default preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.load();

    expect(state.hasOnboarded, isFalse);
    expect(state.revealLevel, 0);
    expect(state.needs, 'Peace');
    expect(state.pace, 'Gentle');
  });

  test('updates reveal level', () async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.load();
    await state.updateRevealLevel(2);

    expect(state.revealLevel, 2);
  });
}
