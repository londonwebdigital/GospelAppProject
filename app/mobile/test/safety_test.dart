import 'package:flutter_test/flutter_test.dart';
import 'package:bridge_mobile/utils/safety.dart';

void main() {
  test('detects crisis phrases', () {
    expect(isCrisisText('I want to end my life'), isTrue);
    expect(isCrisisText('today is hard but I will rest'), isFalse);
  });
}
