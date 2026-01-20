import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bridge_mobile/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows onboarding welcome', (tester) async {
    SharedPreferences.setMockInitialValues({
      'hasOnboarded': false,
    });

    await tester.pumpWidget(const BridgeApp());
    await tester.pumpAndSettle();

    expect(find.text('You’re not alone.'), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
