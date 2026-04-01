import 'app_enums.dart';

class RecordingItem {
  const RecordingItem({
    required this.id,
    required this.date,
    required this.language,
    required this.practiceType,
    required this.expectedText,
    required this.recognizedText,
    required this.score,
    required this.durationSeconds,
  });

  final String id;
  final DateTime date;
  final Language language;
  final PracticeType practiceType;
  final String expectedText;
  final String recognizedText;
  final double score;
  final int durationSeconds;
}
