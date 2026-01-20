import '../data/demo_content.dart';

bool isCrisisText(String text) {
  final lower = text.toLowerCase();
  return crisisKeywords.any((keyword) => lower.contains(keyword));
}
