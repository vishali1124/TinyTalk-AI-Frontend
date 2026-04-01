import 'app_enums.dart';

class PracticeSession {
  const PracticeSession({
    required this.id,
    required this.childId,
    required this.practiceItemId,
    required this.language,
    required this.type,
    required this.expectedText,
    required this.recognizedText,
    required this.score,
    required this.createdAt,
    required this.durationSeconds,
  });

  final String id;
  final String childId;
  final String practiceItemId;
  final Language language;
  final PracticeType type;
  final String expectedText;
  final String recognizedText;
  final double score;
  final DateTime createdAt;
  final int durationSeconds;
}
