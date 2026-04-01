import 'app_enums.dart';

class ChildProfile {
  const ChildProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.level,
    required this.focusLanguages,
    this.avatarUrl,
  });

  final String id;
  final String name;
  final int age;
  final String level;
  final List<Language> focusLanguages;
  final String? avatarUrl;
}
