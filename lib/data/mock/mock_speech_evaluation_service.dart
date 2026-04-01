import '../models/practice_item.dart';

class MockSpeechResult {
  const MockSpeechResult({
    required this.recognizedText,
    required this.score,
    required this.feedback,
  });

  final String recognizedText;
  final double score;
  final String feedback;
}

class MockSpeechEvaluationService {
  const MockSpeechEvaluationService();

  Future<MockSpeechResult> evaluate({
    required PracticeItem item,
    required int durationSeconds,
  }) async {
    await Future.delayed(const Duration(milliseconds: 900));

    final shouldFail = DateTime.now().millisecondsSinceEpoch % 7 == 0;
    if (shouldFail) {
      throw Exception('Speech evaluation failed');
    }

    final score = _scoreForDuration(durationSeconds);
    final recognizedText = item.text;
    final feedback = _feedback(score);

    return MockSpeechResult(
      recognizedText: recognizedText,
      score: score,
      feedback: feedback,
    );
  }

  double _scoreForDuration(int seconds) {
    final base = 0.7 + (seconds % 10) * 0.02;
    return base.clamp(0.72, 0.95).toDouble();
  }

  String _feedback(double score) {
    if (score >= 0.9) return 'Fantastic clarity!';
    if (score >= 0.8) return 'Great effort, keep it up!';
    return 'Nice try! Let\'s practice again.';
  }
}
