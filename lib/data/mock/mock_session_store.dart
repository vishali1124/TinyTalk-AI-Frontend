import '../models/practice_session.dart';

class MockSessionStore {
  static final List<PracticeSession> _sessions = [];

  static List<PracticeSession> get sessions => List.unmodifiable(_sessions);

  static void add(PracticeSession session) {
    _sessions.add(session);
  }

  static double averageScore(String childId) {
    final childSessions = _sessions.where((s) => s.childId == childId).toList();
    if (childSessions.isEmpty) return 0.0;
    final total = childSessions.map((s) => s.score).reduce((a, b) => a + b);
    return total / childSessions.length;
  }
}
