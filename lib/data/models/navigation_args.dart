import 'app_enums.dart';
import 'child_profile.dart';
import 'practice_item.dart';

class PracticeListArgs {
  const PracticeListArgs({
    required this.language,
    required this.type,
  });

  final Language language;
  final PracticeType type;
}

class SpeechPracticeArgs {
  const SpeechPracticeArgs({
    required this.item,
  });

  final PracticeItem item;
}

class ResultArgs {
  const ResultArgs({
    required this.item,
    required this.recognizedText,
    required this.score,
  });

  final PracticeItem item;
  final String recognizedText;
  final double score;
}

class ChildDetailArgs {
  const ChildDetailArgs({
    required this.child,
  });

  final ChildProfile child;
}
