class WeeklyProgress {
  const WeeklyProgress({
    required this.dayLabel,
    required this.completion,
    required this.minutes,
  });

  final String dayLabel;
  final double completion;
  final int minutes;
}

class ProgressSummary {
  const ProgressSummary({
    required this.overall,
    required this.english,
    required this.tamil,
    required this.word,
    required this.sentence,
  });

  final double overall;
  final double english;
  final double tamil;
  final double word;
  final double sentence;
}
