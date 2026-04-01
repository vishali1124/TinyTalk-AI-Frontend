import '../models/app_enums.dart';
import '../models/child_profile.dart';
import '../models/practice_item.dart';
import '../models/progress_models.dart';
import '../models/recording_item.dart';
import '../models/user_profile.dart';

class MockData {
  static const parentProfile = UserProfile(
    id: 'parent_1',
    name: 'Ava Perera',
    email: 'ava.parent@tinytalk.ai',
    role: UserRole.parent,
    avatarUrl: null,
  );

  static const therapistProfile = UserProfile(
    id: 'therapist_1',
    name: 'Dr. Ravi Silva',
    email: 'ravi.therapist@tinytalk.ai',
    role: UserRole.therapist,
    avatarUrl: null,
  );

  static const children = [
    ChildProfile(
      id: 'child_1',
      name: 'Maya',
      age: 6,
      level: 'Level 2',
      focusLanguages: [Language.english, Language.tamil],
    ),
    ChildProfile(
      id: 'child_2',
      name: 'Arun',
      age: 5,
      level: 'Level 1',
      focusLanguages: [Language.tamil],
    ),
    ChildProfile(
      id: 'child_3',
      name: 'Leah',
      age: 7,
      level: 'Level 3',
      focusLanguages: [Language.english],
    ),
  ];

  static const englishWords = [
    PracticeItem(
      id: 'ew1',
      language: Language.english,
      type: PracticeType.word,
      level: 1,
      text: 'Apple',
    ),
    PracticeItem(
      id: 'ew2',
      language: Language.english,
      type: PracticeType.word,
      level: 1,
      text: 'Ball',
    ),
    PracticeItem(
      id: 'ew3',
      language: Language.english,
      type: PracticeType.word,
      level: 2,
      text: 'Sunshine',
    ),
    PracticeItem(
      id: 'ew4',
      language: Language.english,
      type: PracticeType.word,
      level: 2,
      text: 'Rainbow',
    ),
    PracticeItem(
      id: 'ew5',
      language: Language.english,
      type: PracticeType.word,
      level: 3,
      text: 'Butterfly',
    ),
  ];

  static const tamilWords = [
    PracticeItem(
      id: 'tw1',
      language: Language.tamil,
      type: PracticeType.word,
      level: 1,
      text: 'அம்மா',
    ),
    PracticeItem(
      id: 'tw2',
      language: Language.tamil,
      type: PracticeType.word,
      level: 1,
      text: 'பந்து',
    ),
    PracticeItem(
      id: 'tw3',
      language: Language.tamil,
      type: PracticeType.word,
      level: 2,
      text: 'நிறம்',
    ),
    PracticeItem(
      id: 'tw4',
      language: Language.tamil,
      type: PracticeType.word,
      level: 2,
      text: 'மரத்தி',
    ),
  ];

  static const englishSentences = [
    PracticeItem(
      id: 'es1',
      language: Language.english,
      type: PracticeType.sentence,
      level: 1,
      text: 'I see a red ball.',
    ),
    PracticeItem(
      id: 'es2',
      language: Language.english,
      type: PracticeType.sentence,
      level: 2,
      text: 'The cat is on the mat.',
    ),
    PracticeItem(
      id: 'es3',
      language: Language.english,
      type: PracticeType.sentence,
      level: 3,
      text: 'We will go to the park today.',
    ),
  ];

  static const tamilSentences = [
    PracticeItem(
      id: 'ts1',
      language: Language.tamil,
      type: PracticeType.sentence,
      level: 1,
      text: 'நான் ஒரு பந்து பார்க்கிறேன்.',
    ),
    PracticeItem(
      id: 'ts2',
      language: Language.tamil,
      type: PracticeType.sentence,
      level: 2,
      text: 'பூனை பாயில் இருக்கிறது.',
    ),
  ];

  static List<PracticeItem> practiceItems = [
    ...englishWords,
    ...tamilWords,
    ...englishSentences,
    ...tamilSentences,
  ];

  static List<PracticeItem> practiceBy(Language language, PracticeType type) {
    return practiceItems
        .where((item) => item.language == language && item.type == type)
        .toList();
  }

  static const progressSummary = ProgressSummary(
    overall: 0.68,
    english: 0.72,
    tamil: 0.58,
    word: 0.74,
    sentence: 0.62,
  );

  static const weeklyProgress = [
    WeeklyProgress(dayLabel: 'Mon', completion: 0.6, minutes: 12),
    WeeklyProgress(dayLabel: 'Tue', completion: 0.7, minutes: 18),
    WeeklyProgress(dayLabel: 'Wed', completion: 0.5, minutes: 10),
    WeeklyProgress(dayLabel: 'Thu', completion: 0.8, minutes: 22),
    WeeklyProgress(dayLabel: 'Fri', completion: 0.65, minutes: 16),
    WeeklyProgress(dayLabel: 'Sat', completion: 0.9, minutes: 26),
    WeeklyProgress(dayLabel: 'Sun', completion: 0.4, minutes: 8),
  ];

  static final recordings = [
    RecordingItem(
      id: 'rec1',
      date: DateTime(2026, 3, 10, 16, 20),
      language: Language.english,
      practiceType: PracticeType.word,
      expectedText: 'Apple',
      recognizedText: 'Apple',
      score: 0.92,
      durationSeconds: 14,
    ),
    RecordingItem(
      id: 'rec2',
      date: DateTime(2026, 3, 9, 10, 5),
      language: Language.tamil,
      practiceType: PracticeType.word,
      expectedText: 'பந்து',
      recognizedText: 'பந்து',
      score: 0.85,
      durationSeconds: 11,
    ),
    RecordingItem(
      id: 'rec3',
      date: DateTime(2026, 3, 8, 9, 45),
      language: Language.english,
      practiceType: PracticeType.sentence,
      expectedText: 'The cat is on the mat.',
      recognizedText: 'The cat is on the mat',
      score: 0.78,
      durationSeconds: 22,
    ),
  ];

  static const motivationalLines = [
    'Great job! Keep speaking clearly!',
    'You are doing amazing today!',
    'Small steps make big progress!',
  ];
}
